-- File explorer (LazyVim-style): <leader>e toggles, \ reveals the current file.
-- Dotfiles and gitignored files are shown, as in the previous LazyVim config.
vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

require('neo-tree').setup {
  close_if_last_window = true,
  filesystem = {
    follow_current_file = { enabled = true },
    use_libuv_file_watcher = true,
    filtered_items = {
      visible = true, -- show filtered items (dimmed) instead of hiding them
      hide_dotfiles = false,
      hide_gitignored = false,
    },
    window = {
      mappings = {
        ['\\'] = 'close_window',
      },
    },
  },
}

vim.keymap.set('n', '<leader>e', '<Cmd>Neotree toggle<CR>', { desc = 'Explorer (Neo-tree)', silent = true })
vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'Neo-tree reveal file', silent = true })
vim.keymap.set('n', '<leader>ge', '<Cmd>Neotree float git_status<CR>', { desc = 'Git explorer', silent = true })
