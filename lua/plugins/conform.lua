-- Formatação: formatter dedicado quando houver, senão o do LSP.
-- Formata ao salvar; <leader>tf liga/desliga (global).
local conform = require('conform')

local prettier = { 'prettierd' }

conform.setup({
  formatters_by_ft = {
    lua = { 'stylua' },
    python = { 'ruff_organize_imports', 'ruff_format' },
    javascript = prettier,
    javascriptreact = prettier,
    typescript = prettier,
    typescriptreact = prettier,
    vue = prettier,
    css = prettier,
    scss = prettier,
    html = prettier,
    json = prettier,
    jsonc = prettier,
    yaml = prettier,
    markdown = prettier,
    sh = { 'shfmt' },
    bash = { 'shfmt' },
    rust = { 'rustfmt' }, -- vem com o rustup
  },
  default_format_opts = { lsp_format = 'fallback' },
  format_on_save = function()
    if vim.g.autoformat == false then return end
    return { timeout_ms = 1000 }
  end,
})

-- gq também usa o conform
vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

vim.keymap.set({ 'n', 'x' }, '<leader>cf', function() conform.format({ async = true }) end, { desc = 'Code format' })
vim.keymap.set('n', '<leader>tf', function()
  vim.g.autoformat = vim.g.autoformat == false
  vim.notify('Format on save: ' .. (vim.g.autoformat and 'ligado' or 'desligado'))
end, { desc = 'Toggle format on save' })
