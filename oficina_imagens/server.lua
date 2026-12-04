-- Oficina Imagens (servidor)
--  /imagens           abre o catalogo de imagens no jogo (admin)
--  /imagens_faltando  lista no console o que a sua cidade usa e nao tem imagem (itens, armas, cavalos e carrocas)
--                     e grava a lista em oficina_imagens/faltando.txt, com sugestao de icone parecido do pacote

local RES = GetCurrentResourceName()

-- ===================== o que a pasta tem =====================
-- O script vem SEM imagens: voce coloca as suas nas pastas (modelos, itens, armas, blips, equipamentos).
-- catalogo/catalogo.json e a lista de NOMES conhecidos do jogo; aqui contam so as imagens que existem de verdade.
local Pack = {}      -- Pack[pasta][nome] = true            (so o que existe)
local Catalogo = {}  -- Catalogo[pasta] = { ext, itens }    (so o que existe, para a tela do /imagens)
do
    local raw = LoadResourceFile(RES, 'catalogo/catalogo.json')
    local ok, cat = pcall(json.decode, raw or '')
    if ok and type(cat) == 'table' and type(cat.pastas) == 'table' then
        for pasta, lista in pairs(cat.pastas) do
            local ext = lista.ext or (pasta == 'blips' and 'png' or 'webp')
            Pack[pasta] = {}
            Catalogo[pasta] = { ext = ext, itens = {} }
            for _, e in ipairs(lista.itens or {}) do
                if LoadResourceFile(RES, ('%s/%s.%s'):format(pasta, e[1], ext)) then
                    Pack[pasta][e[1]] = true
                    Catalogo[pasta].itens[#Catalogo[pasta].itens + 1] = e
                end
            end
        end
    else
        print('^3[oficina_imagens] catalogo/catalogo.json nao foi encontrado: /imagens_faltando fica sem sugestoes^7')
    end
end

exports('Tem', function(pasta, nome) return Pack[pasta] ~= nil and Pack[pasta][tostring(nome or ''):lower()] == true end)
exports('Url', function(pasta, nome, ext)
    if type(pasta) ~= 'string' or type(nome) ~= 'string' then return nil end
    return ('nui://%s/%s/%s.%s'):format(RES, pasta, nome:lower(), ext or (pasta == 'blips' and 'png' or 'webp'))
end)

-- ===================== quem pode usar =====================
local function isAdmin(src)
    if src == 0 then return true end
    if IsPlayerAceAllowed(src, 'command') or IsPlayerAceAllowed(src, 'god') or IsPlayerAceAllowed(src, 'admin') then return true end
    if GetResourceState('rsg-core') == 'started' then
        local ok, core = pcall(function() return exports['rsg-core']:GetCoreObject() end)
        if ok and core and core.Functions and core.Functions.HasPermission then
            for _, r in ipairs({ 'god', 'admin' }) do if core.Functions.HasPermission(src, r) then return true end end
        end
    end
    if GetResourceState('vorp_core') == 'started' then
        local ok, core = pcall(function() return exports.vorp_core:GetCore() end)
        if ok and core and core.getUser then
            local u = core.getUser(src)
            local g = u and u.getGroup
            if type(g) == 'function' then g = g() end   -- em versoes antigas e funcao, nas novas e valor
            local ch = u and u.getUsedCharacter
            local cg = type(ch) == 'table' and ch.group or nil
            if g == 'admin' or g == 'superadmin' or cg == 'admin' or cg == 'superadmin' then return true end
        end
    end
    return false
end

RegisterCommand('imagens', function(src)
    if src == 0 then return print('[oficina_imagens] /imagens abre o catalogo dentro do jogo. No console use: imagens_faltando') end
    if not isAdmin(src) then return end
    TriggerClientEvent('oficina_imagens:abrir', src, Catalogo)
end, false)

-- ===================== o que a cidade usa =====================
local INV = {   -- inventario ligado e pasta das imagens dele
    { 'oficina_inventario', 'html/images/' },
    { 'rsg-inventory', 'html/images/' },
    { 'vorp_inventory', 'html/img/items/' },
    { 'RINGOinventory', 'html/img/items/' },
}
local function inventory()
    for _, r in ipairs(INV) do if GetResourceState(r[1]) == 'started' then return r[1], r[2] end end
end
local function fileIn(res, base, name)
    for _, ext in ipairs({ '.png', '.webp', '.jpg' }) do
        if LoadResourceFile(res, base .. name .. ext) then return true end
    end
    if name:find('%.%a+$') and LoadResourceFile(res, base .. name) then return true end
    return false
end

local function cityItems()
    local out = {}
    if GetResourceState('rsg-core') == 'started' then
        local ok, core = pcall(function() return exports['rsg-core']:GetCoreObject() end)
        if ok and core and core.Shared and core.Shared.Items then
            for name, it in pairs(core.Shared.Items) do
                if type(it) == 'table' and it.type ~= 'weapon' then out[#out + 1] = { name = name, label = it.label, image = it.image } end
            end
        end
    elseif GetResourceState('oxmysql') == 'started' then   -- VORP: os itens ficam na tabela items do banco
        local ok, rows = pcall(function() return exports.oxmysql:query_async('SELECT item, label FROM items') end)
        if ok and rows then for _, r in ipairs(rows) do out[#out + 1] = { name = r.item, label = r.label } end end
    end
    table.sort(out, function(a, b) return a.name < b.name end)
    return out
end

local function cityWeapons()
    local out, seen = {}, {}
    if GetResourceState('rsg-core') == 'started' then
        local ok, core = pcall(function() return exports['rsg-core']:GetCoreObject() end)
        if ok and core and core.Shared then
            for _, w in pairs(core.Shared.Weapons or {}) do
                local n = type(w) == 'table' and w.name and tostring(w.name):lower()
                if n and n:find('^weapon_') and not seen[n] then seen[n] = true out[#out + 1] = n end
            end
            for name, it in pairs(core.Shared.Items or {}) do
                local n = tostring(name):lower()
                if type(it) == 'table' and it.type == 'weapon' and n:find('^weapon_') and not seen[n] then seen[n] = true out[#out + 1] = n end
            end
        end
    end
    -- VORP: as armas ficam no config do vorp_inventory (lista de WEAPON_XXX)
    if GetResourceState('vorp_inventory') == 'started' then
        for _, f in ipairs({ 'config/weapons.lua', 'shared/weapons.lua', 'config/config.lua', 'config.lua', 'shared/config.lua' }) do
            local txt = LoadResourceFile('vorp_inventory', f)
            if txt then
                for w in txt:gmatch('[Ww][Ee][Aa][Pp][Oo][Nn]_[%w_]+') do
                    local n = w:lower()
                    if not seen[n] and #n < 60 then seen[n] = true out[#out + 1] = n end
                end
            end
        end
    end
    table.sort(out)
    return out
end

-- cavalos e carrocas que os scripts de estabulo oferecem (le o texto dos configs)
local STABLES = { 'oficina_estabulo', 'rsg-stables', 'rsg-wagons', 'vorp_stables', 'bcc-stables', 'bcc-wagons' }
local function cityModels()
    local out, seen = {}, {}
    for _, r in ipairs(STABLES) do
        if GetResourceState(r) == 'started' then
            for _, f in ipairs({ 'config.lua', 'shared/config.lua', 'shared/horses.lua', 'shared/wagons.lua', 'config/horses.lua', 'config/wagons.lua', 'configs/horses.lua', 'configs/wagons.lua' }) do
                local txt = LoadResourceFile(r, f)
                if txt then
                    for m in txt:gmatch("['\"]([%w_]+)['\"]") do
                        local n = m:lower()
                        if (n:find('^a_c_horse') or n:find('^a_c_donkey') or n:find('wagon') or n:find('^cart%d') or n:find('^buggy%d') or n:find('^coach%d') or n:find('^stagecoach'))
                            and #n < 60 and not seen[n] then seen[n] = true out[#out + 1] = n end
                    end
                end
            end
        end
    end
    table.sort(out)
    return out
end

-- icone parecido do pacote para um item sem imagem (pelas palavras do nome)
local STOP = { item = 1, the = 1, de = 1, da = 1, ['do'] = 1, a = 1, o = 1, x = 1 }
local function words(s)
    local t = {}
    for w in tostring(s or ''):lower():gsub('[^%a%d]+', ' '):gmatch('%S+') do if #w > 2 and not STOP[w] then t[#t + 1] = w end end
    return t
end
local function suggest(name, label)
    local list = Pack.itens
    if not list then return nil end
    local want = words(name)
    if #want == 0 then return nil end
    local best, score = nil, 0
    for icon in pairs(list) do
        local s = 0
        for _, w in ipairs(want) do if icon:find(w, 1, true) then s = s + #w end end
        if s > score or (s == score and best and #icon < #best) then best, score = icon, s end
    end
    return score >= 4 and best or nil
end

RegisterCommand('imagens_faltando', function(src)
    if not isAdmin(src) then return end
    local lines = {}
    local function add(s) lines[#lines + 1] = s end
    add('Oficina Imagens - o que a cidade usa e nao tem imagem')
    add(('Gerado em %s'):format(os.date('%d/%m/%Y %H:%M')))
    add('')

    -- itens
    local invRes, invDir = inventory()
    local items = cityItems()
    local miss = {}
    if invRes and #items > 0 then
        for _, it in ipairs(items) do
            local img = type(it.image) == 'string' and it.image ~= '' and it.image:gsub('%.%a+$', '') or it.name
            if not fileIn(invRes, invDir, img) and not fileIn(invRes, invDir, it.name) then miss[#miss + 1] = it end
        end
        add(('== ITENS sem imagem em %s/%s (%d de %d)'):format(invRes, invDir, #miss, #items))
        for _, it in ipairs(miss) do
            local s = suggest(it.name, it.label)
            add(('  %-32s %s%s'):format(it.name, it.label or '', s and ('   -> parecido no pacote: itens/' .. s .. '.webp') or ''))
        end
    else
        add('== ITENS: nenhum inventario conhecido ligado (oficina_inventario, rsg-inventory, vorp_inventory)')
    end
    add('')

    -- armas
    local weapons = cityWeapons()
    local wm = {}
    for _, w in ipairs(weapons) do if not (Pack.armas and Pack.armas[w]) then wm[#wm + 1] = w end end
    add(('== ARMAS sem icone em oficina_imagens/armas (%d de %d)'):format(#wm, #weapons))
    for _, w in ipairs(wm) do add('  ' .. w) end
    add('')

    -- cavalos e carrocas
    local models = cityModels()
    local mm = {}
    for _, m in ipairs(models) do if not (Pack.modelos and Pack.modelos[m]) then mm[#mm + 1] = m end end
    add(('== CAVALOS E CARROCAS sem foto em oficina_imagens/modelos (%d de %d)'):format(#mm, #models))
    for _, m in ipairs(mm) do add('  ' .. m) end
    add('')
    add('Para completar: salve a imagem com o nome exato (minusculas) na pasta indicada e rode: ensure ' .. RES)

    local txt = table.concat(lines, '\n')
    SaveResourceFile(RES, 'faltando.txt', txt, -1)
    print(txt)
    if src ~= 0 then
        TriggerClientEvent('chat:addMessage', src, { args = { 'Oficina Imagens', ('Lista pronta: %d itens, %d armas e %d cavalos/carrocas sem imagem. Veja o console (F8 do servidor) ou o arquivo oficina_imagens/faltando.txt'):format(#miss, #wm, #mm) } })
    end
    print(('^2[oficina_imagens] lista salva em %s/faltando.txt^7'):format(RES))
end, false)

CreateThread(function()
    local n = 0
    for _, l in pairs(Pack) do for _ in pairs(l) do n = n + 1 end end
    if n == 0 then
        print('^3[oficina_imagens] pronto, mas as pastas estao vazias: coloque as suas imagens em modelos/, itens/, armas/, blips/ e equipamentos/ (veja o LEIA-ME.txt).^7')
    else
        print(('^2[oficina_imagens] pronto: %d imagens. /imagens abre o catalogo, imagens_faltando mostra o que falta.^7'):format(n))
    end
end)
