fx_version 'cerulean'
game 'rdr3'
rdr3_warning 'I acknowledge that this is a prerelease build of RedM, and I am aware my resources *will* become incompatible once RedM ships.'
lua54 'yes'

author 'Oficina Do Faroeste'
name 'oficina_imagens'
description 'Oficina Imagens - organizador GRATIS de imagens para cidades RedM (RSG Core e VORP Core). Vem sem imagens: voce coloca as suas nas pastas.'
version '3.0.0'

-- O script vem SEM imagens. Coloque as suas nas pastas; os scripts mostram com: nui://oficina_imagens/<pasta>/<nome>.<extensao>
--   modelos/       cavalos, carrocas, animais e NPCs   (nome do modelo .webp)
--   itens/         icones de itens do inventario       (nome do icone .webp)
--   armas/         icones das armas                    (weapon_xxx.webp)
--   blips/         icones dos blips do mapa            (blip_xxx.png)  + blips/_hashes.json (hash -> nome)
--   equipamentos/  selas, mantas, alforjes, redeas...  (codigo da peca .webp)
-- Comandos (so admin / console):  /imagens  (catalogo com busca)   imagens_faltando  (o que falta na sua cidade)

client_script 'client.lua'
server_script 'server.lua'

ui_page 'catalogo/index.html'

files {
    'catalogo/index.html',
    'catalogo/catalogo.json',
    'modelos/*',
    'itens/*',
    'armas/*',
    'blips/*',
    'equipamentos/*',
}
