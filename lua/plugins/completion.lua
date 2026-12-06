-- Autocompletion (blink.cmp) and snippets (LuaSnip + friendly-snippets).
--  <C-y> accept   <C-space> open menu/docs   <C-n>/<C-p> select   <C-e> hide
--  <Tab>/<S-Tab> jump inside a snippet   <C-k> toggle signature help
vim.pack.add {
  { src = 'https://github.com/L3MON4D3/LuaSnip', version = vim.version.range '2.*' },
  'https://github.com/rafamadriz/friendly-snippets',
  { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range '1.*' },
}

require('luasnip').setup {}
require('luasnip.loaders.from_vscode').lazy_load()

require('blink.cmp').setup {
  -- 'default' (<C-y> accepts), 'super-tab' (<Tab> accepts) or 'enter' (<CR> accepts)
  keymap = { preset = 'default' },
  appearance = { nerd_font_variant = 'mono' },
  completion = {
    documentation = { auto_show = false, auto_show_delay_ms = 500 },
  },
  sources = { default = { 'lsp', 'path', 'snippets' } },
  snippets = { preset = 'luasnip' },
  fuzzy = { implementation = 'lua' }, -- or 'prefer_rust_with_warning' for the faster Rust matcher
  signature = { enabled = true },
}
