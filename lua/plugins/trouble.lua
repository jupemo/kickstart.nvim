-- Trouble: a nice list for diagnostics, references, quickfix, etc. (LazyVim keymaps)
vim.pack.add { 'https://github.com/folke/trouble.nvim' }
require('trouble').setup {}

local map = function(lhs, rhs, desc) vim.keymap.set('n', lhs, rhs, { desc = desc }) end
map('<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', 'Diagnostics (Trouble)')
map('<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', 'Buffer diagnostics (Trouble)')
map('<leader>cs', '<cmd>Trouble symbols toggle<cr>', 'Symbols (Trouble)')
map('<leader>cS', '<cmd>Trouble lsp toggle<cr>', 'LSP references/definitions (Trouble)')
map('<leader>xL', '<cmd>Trouble loclist toggle<cr>', 'Location list (Trouble)')
map('<leader>xQ', '<cmd>Trouble qflist toggle<cr>', 'Quickfix list (Trouble)')
map('[q', function()
  if require('trouble').is_open() then
    require('trouble').prev { skip_groups = true, jump = true }
  else
    pcall(vim.cmd.cprev)
  end
end, 'Previous trouble/quickfix item')
map(']q', function()
  if require('trouble').is_open() then
    require('trouble').next { skip_groups = true, jump = true }
  else
    pcall(vim.cmd.cnext)
  end
end, 'Next trouble/quickfix item')
