-- Saltos rápidos: s + 2 caracteres + label. Também melhora f/F/t/T.
local flash = require('flash')
flash.setup()

local map = vim.keymap.set
map({ 'n', 'x', 'o' }, 's', flash.jump, { desc = 'Flash' })
map({ 'n', 'x', 'o' }, 'S', flash.treesitter, { desc = 'Flash treesitter' })
map('o', 'r', flash.remote, { desc = 'Remote flash' })
map({ 'o', 'x' }, 'R', flash.treesitter_search, { desc = 'Treesitter search' })
map('c', '<C-s>', flash.toggle, { desc = 'Toggle flash search' })
