<p align="center"><img src="banner.webp" alt="Oficina Imagens"></p>

<h1 align="center">🖼️ Oficina Imagens</h1>

<p align="center">
  <b>O lugar das imagens da sua cidade.</b> Pastas padrão, catálogo no jogo e a lista do que está faltando.<br>
  <i>Image organizer for RedM (RSG Core and VORP): one standard address for every script. Ships without images.</i>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/RedM-cerulean-b9781f?style=for-the-badge" alt="RedM">
  <img src="https://img.shields.io/badge/RSG_Core-✔-2e7d32?style=for-the-badge" alt="RSG Core">
  <img src="https://img.shields.io/badge/VORP_Core-✔-2e7d32?style=for-the-badge" alt="VORP Core">
  <img src="https://img.shields.io/badge/versão-3.0.0-e8a93c?style=for-the-badge" alt="Versão 3.0.0">
  <img src="https://img.shields.io/badge/grátis-sem_chave-c8432f?style=for-the-badge" alt="Grátis">
  <img src="https://img.shields.io/badge/licença-CC_BY--NC--SA_4.0-555?style=for-the-badge" alt="Licença CC BY-NC-SA 4.0">
</p>

<p align="center">
  <a href="https://oficinadofaroeste.shop/scripts/oficina-imagens/">🌐 Site</a> ·
  <a href="https://oficinadofaroeste.shop/docs/oficina-imagens/">📚 Documentação</a> ·
  <a href="../../releases/latest">⬇️ Baixar</a> ·
  <a href="https://discord.gg/xFrQa5n6sv">💬 Discord</a>
</p>

---

> 📦 **O script vem sem imagens.** Você coloca as suas nas pastas e todos os scripts que usam o endereço padrão passam a mostrar.

## 🛠️ Requisitos

| Precisa de | Para quê |
|---|---|
| 🤠 **rsg-core** ou **vorp_core** | o core da sua cidade |
| 🖼️ **As suas imagens** | `.webp` (ou `.png` nos blips), nome em minúsculas |

## ✨ O que tem

### 📁 Pastas padrão
- `modelos` · `itens` · `armas` · `blips` · `equipamentos`
- Um endereço só para todos os scripts: coloca a imagem **uma vez** e ela aparece em todos

### 🔎 Catálogo no jogo (`/imagens`)
- Mostra as imagens que você colocou, separadas por pasta
- Busca por nome
- Clique numa imagem e o endereço dela é copiado

### 📋 O que falta (`imagens_faltando`)
- Lê a sua cidade e lista o que **não tem imagem**:
  itens do inventário, armas e cavalos/carroças dos estábulos
- Funciona com `oficina_inventario`, `rsg-inventory` e `vorp_inventory`
- Salva a lista em `oficina_imagens/faltando.txt`

### 🧑‍💻 Para os seus scripts
- `Url(pasta, nome)` monta o endereço
- `Tem(pasta, nome)` diz se a imagem existe

## 📂 Instalação

1. Baixe o **[oficina_imagens.zip](../../releases/latest)** e extraia.
2. Coloque a pasta `oficina_imagens` em `resources` (**não mude o nome**).
3. No `server.cfg`, antes dos scripts que usam as imagens:
   ```cfg
   ensure oficina_imagens
   ```
4. Coloque as suas imagens nas pastas (tabela abaixo).
5. Reinicie o servidor. O console diz quantas imagens ele achou. 🎉

## 🗂️ Onde colocar cada imagem

| Pasta | O que vai | Nome do arquivo |
|---|---|---|
| `modelos/` | 🐎 cavalos, carroças, animais e NPCs | nome do modelo · `a_c_horse_arabian_white.webp` |
| `itens/` | 🍞 ícones de itens | nome do item · `consumable_apple.webp` |
| `armas/` | 🔫 ícones das armas | `weapon_revolver_cattleman.webp` |
| `blips/` | 📍 ícones dos blips do mapa | `blip_shop_store.png` |
| `equipamentos/` | 🐴 selas, mantas, alforjes, rédeas | código da peça · `.webp` |

> 💡 Colocou imagens novas? Rode `ensure oficina_imagens` no console.
> Imagem que não existir aparece com um ícone no lugar: nada quebra.

## 🎮 Comandos (admin ou console)

| Comando | O que faz |
|---|---|
| `/imagens` | Abre o catálogo no jogo com as imagens que você colocou |
| `imagens_faltando` | Lista no console o que a sua cidade usa e ainda não tem imagem |

Quem pode usar: ace de admin no `server.cfg`, `god`/`admin` no RSG Core ou `admin`/`superadmin` no VORP. O console sempre pode.

## 🧑‍💻 Usar no seu script

```lua
-- endereço da imagem (cliente ou servidor)
local url = exports.oficina_imagens:Url('modelos', 'a_c_horse_arabian_white')
-- nui://oficina_imagens/modelos/a_c_horse_arabian_white.webp

-- saber se a imagem existe (servidor)
if exports.oficina_imagens:Tem('armas', 'weapon_bow') then
    -- tem
end
```

```html
<!-- direto no HTML / NUI -->
<img src="nui://oficina_imagens/modelos/a_c_horse_arabian_white.webp">
<img src="nui://oficina_imagens/blips/blip_shop_store.png">
```

## ❓ Problemas comuns

<details><summary><b>O console diz que as pastas estão vazias</b></summary>

O script vem sem imagens. Coloque as suas nas pastas e rode `ensure oficina_imagens`.
</details>

<details><summary><b>Coloquei a imagem e ela não aparece</b></summary>

Confira o nome (minúsculas, igual ao do jogo), a extensão (`.webp`, ou `.png` nos blips) e se não ficou pasta dentro de pasta (`modelos/modelos/foto.webp`).
</details>

<details><summary><b>O /imagens não abre</b></summary>

O comando é só para admin. Veja se você tem admin no core ou ace de admin no `server.cfg`.
</details>

## 🤝 Créditos

- **Oficina Do Faroeste**: código, catálogo e ideia
- Lista de nomes dos blips (`blips/_hashes.json`): **femga / rdr3_discoveries**

## 📜 Licença

**[CC BY-NC-SA 4.0](LICENSE)** (Creative Commons, uso não comercial).

- ✅ Pode usar de graça no seu servidor
- ✅ Pode mudar para a sua cidade
- ✅ Pode repassar, **dando o crédito** à Oficina Do Faroeste e mantendo esta mesma licença
- ❌ **Não pode vender**, revender nem colocar dentro de scripts pagos

<sub>Red Dead Redemption 2 pertence à Rockstar Games. Projeto sem ligação oficial com ela.</sub>
