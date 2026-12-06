-- Neovim config, started from kickstart.nvim (https://github.com/nvim-lua/kickstart.nvim).
-- Plugins are managed by Neovim's built-in `vim.pack` (`:help vim.pack`).
--   Update plugins:  :lua vim.pack.update()
--   Health check:    :checkhealth
--
-- Layout:
--   lua/config/   options, keymaps, autocmds
--   lua/plugins/  one file per plugin/feature
-- To disable a feature, comment out its line below. To add one, create a file in lua/plugins/ and list it here.

require 'config.options' -- must be first: sets <leader>
require 'config.autocmds' -- must come before plugins: registers plugin build hooks
require 'config.keymaps'

for _, plugin in ipairs {
  -- UI
  'colorscheme',
  'mini', -- icons, textobjects, surround, pairs, statusline
  'which-key',
  'noice',
  'dashboard',
  'neo-tree',
  -- Editing / navigation
  'editor', -- guess-indent, todo-comments
  'telescope',
  'trouble',
  -- Git
  'gitsigns',
  'lazygit',
  -- Code
  'lsp',
  'formatting',
  'completion',
  'treesitter',
  'markdown', -- render-markdown.nvim
  -- Optional kickstart examples (uncomment to try):
  -- 'kickstart.plugins.debug',       -- debugger (DAP)
  -- 'kickstart.plugins.indent_line', -- indentation guides
  -- 'kickstart.plugins.lint',        -- nvim-lint
} do
  require(plugin:find '%.' and plugin or 'plugins.' .. plugin)
end

-- vim: ts=2 sts=2 sw=2 et
