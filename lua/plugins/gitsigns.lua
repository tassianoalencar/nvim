-- Git na signcolumn + ações por hunk (prefixo <leader>g)
local gitsigns = require('gitsigns')

gitsigns.setup({
  on_attach = function(buf)
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
    end

    -- Navegação (em modo diff mantém o ]c/[c nativo)
    map('n', ']c', function()
      if vim.wo.diff then return vim.cmd.normal({ ']c', bang = true }) end
      gitsigns.nav_hunk('next')
    end, 'Next git hunk')
    map('n', '[c', function()
      if vim.wo.diff then return vim.cmd.normal({ '[c', bang = true }) end
      gitsigns.nav_hunk('prev')
    end, 'Prev git hunk')

    map('n', '<leader>gs', gitsigns.stage_hunk, 'Stage/unstage hunk')
    map('n', '<leader>gr', gitsigns.reset_hunk, 'Reset hunk')
    map('x', '<leader>gs', function() gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end, 'Stage selection')
    map('x', '<leader>gr', function() gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end, 'Reset selection')
    map('n', '<leader>gS', gitsigns.stage_buffer, 'Stage buffer')
    map('n', '<leader>gR', gitsigns.reset_buffer, 'Reset buffer')
    map('n', '<leader>gp', gitsigns.preview_hunk_inline, 'Preview hunk')
    map('n', '<leader>gb', function() gitsigns.blame_line({ full = true }) end, 'Blame line')
    map('n', '<leader>gB', gitsigns.blame, 'Blame file')
    map('n', '<leader>gd', gitsigns.diffthis, 'Diff this')

    -- Text object: ih = hunk (ex.: dih, vih)
    map({ 'o', 'x' }, 'ih', gitsigns.select_hunk, 'Git hunk')
  end,
})
