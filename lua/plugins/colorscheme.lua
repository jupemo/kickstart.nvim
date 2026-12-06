-- Colorscheme. Browse others with <leader>uC.
vim.pack.add { 'https://github.com/folke/tokyonight.nvim' }

require('tokyonight').setup {
  styles = {
    comments = { italic = false },
  },
}

-- Variants: tokyonight-night, -storm, -moon, -day
vim.cmd.colorscheme 'tokyonight-night'
