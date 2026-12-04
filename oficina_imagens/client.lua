-- Oficina Imagens (cliente): abre e fecha o catalogo de imagens (/imagens)

local open = false

RegisterNetEvent('oficina_imagens:abrir', function(pastas)
    open = true
    SetNuiFocus(true, true)
    SendNUIMessage({ acao = 'abrir', pastas = pastas,
        roupas_homem = GetResourceState('oficina_imagens_roupas_homem') == 'started',
        roupas_mulher = GetResourceState('oficina_imagens_roupas_mulher') == 'started' })
end)

RegisterNUICallback('fechar', function(_, cb)
    open = false
    SetNuiFocus(false, false)
    cb({})
end)

-- endereco de uma imagem do pacote (para outros scripts): exports.oficina_imagens:Url('modelos', 'a_c_horse_arabian_white')
exports('Url', function(pasta, nome, ext)
    if type(pasta) ~= 'string' or type(nome) ~= 'string' then return nil end
    return ('nui://oficina_imagens/%s/%s.%s'):format(pasta, nome:lower(), ext or (pasta == 'blips' and 'png' or 'webp'))
end)

AddEventHandler('onResourceStop', function(r) if r == GetCurrentResourceName() and open then SetNuiFocus(false, false) end end)
