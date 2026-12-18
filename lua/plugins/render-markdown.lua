-- Renderiza markdown no próprio buffer (títulos, tabelas, checkboxes, código).
-- Usa os parsers markdown/markdown_inline do treesitter e o mini.icons.
require('render-markdown').setup({
  file_types = { 'markdown' },
  completions = { lsp = { enabled = true } },
  -- Renderiza em todos os modos (por padrão some no modo de inserção)
  render_modes = true,
  -- Não mostra a sintaxe crua na linha do cursor
  anti_conceal = { enabled = false },
  -- Mantém a sintaxe escondida também na linha do cursor, em qualquer modo
  win_options = {
    concealcursor = { rendered = 'nvic' },
  },
})

local map = vim.keymap.set
map('n', '<leader>tm', '<cmd>RenderMarkdown buf_toggle<cr>', { desc = 'Toggle markdown render (buffer)' })

-- Alterna o conceallevel da janela entre 0 (texto cru) e 2 (esconde a sintaxe)
map('n', '<leader>tc', function()
  vim.wo.conceallevel = vim.wo.conceallevel == 0 and 2 or 0
  vim.notify('conceallevel = ' .. vim.wo.conceallevel)
end, { desc = 'Toggle conceallevel' })
