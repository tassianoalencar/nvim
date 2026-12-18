-- Módulos do mini.nvim (https://github.com/nvim-mini/mini.nvim)

-- Ícones; finge ser o nvim-web-devicons para o nvim-tree e o telescope
require('mini.icons').setup()
MiniIcons.mock_nvim_web_devicons()

require('mini.pairs').setup()

local hipatterns = require 'mini.hipatterns'
hipatterns.setup {
  highlighters = {
    hex_color = hipatterns.gen_highlighter.hex_color(),
  },
}

-- Text objects extras: a)/i) melhores, argumentos (aa/ia), aspas (aq/iq),
-- próximo/anterior (an(/il") etc.
require('mini.ai').setup { n_lines = 500 }

-- Surround com prefixo gs (o `s` fica com o flash.nvim):
--   gsa{motion}{char} adiciona · gsd{char} remove · gsr{old}{new} troca
require('mini.surround').setup {
  mappings = {
    add = 'gsa',
    delete = 'gsd',
    find = 'gsf',
    find_left = 'gsF',
    highlight = 'gsh',
    replace = 'gsr',
    update_n_lines = 'gsn',
  },
}

-- Fecha o buffer sem fechar a janela
require('mini.bufremove').setup()
vim.keymap.set('n', '<leader>bd', function()
  MiniBufremove.delete()
end, { desc = 'Delete buffer' })

-- Statusline (lê o gitsigns e os diagnósticos automaticamente)
require('mini.statusline').setup()

-- Snippets do friendly-snippets servidos como um "LSP" interno,
-- para aparecerem no autocomplete nativo junto com os do servidor
local snippets = require 'mini.snippets'
snippets.setup {
  snippets = { snippets.gen_loader.from_lang() },
}
snippets.start_lsp_server()

-- Mostrador de atalhos: aparece ao digitar um prefixo e esperar
local miniclue = require 'mini.clue'
miniclue.setup {
  triggers = {
    { mode = 'n', keys = '<Leader>' },
    { mode = 'x', keys = '<Leader>' },
    { mode = 'n', keys = 'g' },
    { mode = 'x', keys = 'g' },
    { mode = 'n', keys = '[' },
    { mode = 'n', keys = ']' },
    { mode = 'n', keys = "'" },
    { mode = 'n', keys = '`' },
    { mode = 'x', keys = "'" },
    { mode = 'x', keys = '`' },
    { mode = 'n', keys = '"' },
    { mode = 'x', keys = '"' },
    { mode = 'i', keys = '<C-r>' },
    { mode = 'c', keys = '<C-r>' },
    { mode = 'n', keys = '<C-w>' },
    { mode = 'n', keys = 'z' },
    { mode = 'x', keys = 'z' },
  },
  clues = {
    { mode = 'n', keys = '<Leader>b', desc = '+Buffer' },
    { mode = 'n', keys = '<Leader>c', desc = '+Code' },
    { mode = 'x', keys = '<Leader>c', desc = '+Code' },
    { mode = 'n', keys = '<Leader>f', desc = '+Find' },
    { mode = 'n', keys = '<Leader>g', desc = '+Git' },
    { mode = 'n', keys = '<Leader>s', desc = '+Source/Inspect' },
    { mode = 'n', keys = '<Leader>t', desc = '+Toggle' },
    { mode = 'n', keys = 'gs', desc = '+Surround' },
    miniclue.gen_clues.square_brackets(),
    miniclue.gen_clues.builtin_completion(),
    miniclue.gen_clues.g(),
    miniclue.gen_clues.marks(),
    miniclue.gen_clues.registers(),
    miniclue.gen_clues.windows(),
    miniclue.gen_clues.z(),
  },
  window = { delay = 300 },
}
