-- arborist: gerencia os parsers do treesitter
-- (o highlight é ligado em lua/config/autocmds.lua)
require('arborist').setup()

-- Fixa no topo a função/classe em que o cursor está
require('treesitter-context').setup({ max_lines = 3 })
vim.keymap.set('n', '[x', function() require('treesitter-context').go_to_context(vim.v.count1) end,
  { desc = 'Go to context' })
