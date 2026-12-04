<p align="center"><img src="banner.webp" alt="Oficina Do Faroeste"></p>

# Oficina Imagens

Organizador **grátis** de imagens para cidades **RedM**, da **Oficina Do Faroeste**. Funciona em **RSG Core** e **VORP Core**.

Site: **https://oficinadofaroeste.shop** · Documentação: **https://oficinadofaroeste.shop/docs/oficina-imagens/**

> **O script vem sem imagens.** Ele organiza as imagens que **você** coloca, dá um endereço padrão para todos os scripts usarem e mostra o que está faltando na sua cidade.

## O que tem

- Pastas prontas e organizadas: `modelos`, `itens`, `armas`, `blips` e `equipamentos`
- Endereço padrão para qualquer script: `nui://oficina_imagens/<pasta>/<nome>.webp`
- Catálogo dentro do jogo com busca (`/imagens`): clique e copie o endereço
- Lista do que a sua cidade usa e ainda não tem imagem (`imagens_faltando`): itens, armas, cavalos e carroças
- Funções para outros scripts: `Url` e `Tem`

## Download

- Aba **[Releases](../../releases/latest)** → `oficina_imagens.zip`, ou
- Botão verde **Code → Download ZIP**, aqui em cima.

## Como instalar

1. Coloque a pasta `oficina_imagens` em `resources` (não mude o nome).
2. No `server.cfg`, antes dos scripts que usam as imagens:
   ```cfg
   ensure oficina_imagens
   ```
3. Coloque as suas imagens nas pastas (nome em minúsculas, `.webp`; blips em `.png`).
4. Reinicie o servidor. No console aparece quantas imagens ele achou.

| Pasta | O que vai | Exemplo |
|---|---|---|
| `modelos/` | cavalos, carroças, animais e NPCs (nome do modelo) | `a_c_horse_arabian_white.webp` |
| `itens/` | ícones de itens | `consumable_apple.webp` |
| `armas/` | ícones das armas | `weapon_revolver_cattleman.webp` |
| `blips/` | ícones dos blips do mapa | `blip_shop_store.png` |
| `equipamentos/` | selas, mantas, alforjes, rédeas (código da peça) | `<codigo>.webp` |

Colocou imagens novas? Rode `ensure oficina_imagens` no console.

## Comandos (admin ou console)

| Comando | O que faz |
|---|---|
| `/imagens` | Abre o catálogo no jogo com as imagens que você colocou. Clique numa imagem para copiar o endereço |
| `imagens_faltando` | Mostra no console o que a sua cidade usa e ainda não tem imagem (itens, armas, cavalos e carroças). Também salva em `oficina_imagens/faltando.txt` |

## Usar em outro script

```lua
-- endereço da imagem (cliente ou servidor)
local url = exports.oficina_imagens:Url('modelos', 'a_c_horse_arabian_white')
-- nui://oficina_imagens/modelos/a_c_horse_arabian_white.webp

-- saber se a imagem existe (servidor)
if exports.oficina_imagens:Tem('armas', 'weapon_bow') then end
```

## Suporte

No Discord da Oficina Do Faroeste (link no site).

## Licença

Este script é da **Oficina Do Faroeste** e usa a licença **[CC BY-NC-SA 4.0](LICENSE)** (Creative Commons, uso não comercial).

- ✅ Pode usar de graça no seu servidor
- ✅ Pode mudar para a sua cidade
- ✅ Pode repassar, **dando o crédito** à Oficina Do Faroeste e mantendo esta mesma licença
- ❌ **Não pode vender**, revender nem colocar dentro de scripts pagos

Texto completo: [LICENSE](LICENSE) · https://creativecommons.org/licenses/by-nc-sa/4.0/deed.pt-br

---

Script gratuito: **proibido vender, revender ou colocar dentro de scripts pagos.**
Red Dead Redemption 2 pertence à Rockstar Games. Projeto sem ligação oficial com ela.
