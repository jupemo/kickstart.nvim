-- mini.nvim: a collection of small independent modules.
-- https://github.com/nvim-mini/mini.nvim
vim.pack.add { 'https://github.com/nvim-mini/mini.nvim' }

-- Icons (also pretends to be nvim-web-devicons for plugins that need it)
if vim.g.have_nerd_font then
  require('mini.icons').setup()
  MiniIcons.mock_nvim_web_devicons()
end

-- Better around/inside textobjects
--  va)  - visually select around paren
--  yiiq - yank inside next quote
--  ci'  - change inside quote
require('mini.ai').setup {
  -- Avoid conflicts with built-in incremental selection on Neovim >= 0.12
  mappings = { around_next = 'aa', inside_next = 'ii' },
  n_lines = 500,
}

-- Add/delete/replace surroundings
--  saiw) - surround add inner word with paren
--  sd'   - surround delete quotes
--  sr)'  - surround replace ) with '
require('mini.surround').setup()

-- Auto-close brackets and quotes
require('mini.pairs').setup()

-- Statusline
local statusline = require 'mini.statusline'
statusline.setup { use_icons = vim.g.have_nerd_font }
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function() return '%2l:%-2v' end
