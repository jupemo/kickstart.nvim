-- Lazygit in a floating window. Requires the `lazygit` binary (brew install lazygit).
vim.pack.add {
  'https://github.com/kdheepak/lazygit.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
}

vim.keymap.set('n', '<leader>gg', '<cmd>LazyGit<cr>', { desc = 'Lazygit' })
vim.keymap.set('n', '<leader>gf', '<cmd>LazyGitCurrentFile<cr>', { desc = 'Lazygit current file history' })
vim.keymap.set('n', '<leader>gl', '<cmd>LazyGitLog<cr>', { desc = 'Lazygit log' })
