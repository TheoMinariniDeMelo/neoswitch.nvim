# neoswitch.nvim

`neoswitch.nvim` e um seletor de buffers para Neovim com interface em janela flutuante.

Ele lista os buffers validos abertos, permite navegar com as setas do teclado e troca o buffer da janela atual quando a selecao e confirmada.

## Recursos

- Janela flutuante centralizada.
- Lista de buffers abertos e validos.
- Buffers sem nome aparecem como `[No name]`.
- Navegacao com `<Up>` e `<Down>`.
- Confirmacao com `<CR>`.
- Fechamento com `<Esc>`.

## Requisitos

- Neovim com suporte a API Lua.

## Instalacao

Adicione o plugin ao gerenciador da sua preferencia.

Exemplo com `lazy.nvim`:

```lua
{
  "seu-usuario/neoswitch.nvim",
}
```

## Uso

O modulo principal exporta a funcao `open_switcher()`:

```lua
local neoswitch = require("neoswitch")

vim.keymap.set("n", "<leader>bs", function()
  neoswitch.open_switcher()
end, { desc = "Abrir seletor de buffers" })
```

Ao abrir o seletor:

- `<Up>` move a selecao para cima.
- `<Down>` move a selecao para baixo.
- `<CR>` abre o buffer selecionado na janela atual.
- `<Esc>` fecha a janela flutuante.

## API

### `require("neoswitch").open_switcher()`

Abre a janela flutuante com a lista de buffers.

### `require("neoswitch").close(win)`

Fecha a janela informada.

### `require("neoswitch").open_buffer(current_win, buf)`

Abre o buffer `buf` na janela `current_win`.

## Comportamento atual

- A janela usa borda `rounded`.
- O tamanho da janela e fixo em `70x15`.
- Nao ha funcao `setup()` ou opcoes de configuracao no estado atual do projeto.

## Estrutura

```text
lua/neoswitch/init.lua
lua/neoswitch/buff.lua
lua/neoswitch/switcher.lua
lua/plugin/neoswitch.lua
```
