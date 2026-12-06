-- Shows pending keybinds in a popup.
vim.pack.add { 'https://github.com/folke/which-key.nvim' }

require('which-key').setup {
  delay = 0,
  icons = { mappings = vim.g.have_nerd_font },
  -- Group names for key prefixes
  spec = {
    { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
    { '<leader>sn', group = '[N]oice' },
    { '<leader>f', group = '[F]ile/find' },
    { '<leader>c', group = '[C]ode', mode = { 'n', 'v' } },
    { '<leader>b', group = '[B]uffer' },
    { '<leader>g', group = '[G]it' },
    { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
    { '<leader>x', group = 'Diagnostics/quickfi[x]' },
    { '<leader>u', group = '[U]I toggles' },
    { '<leader>w', group = '[W]indows', proxy = '<c-w>' },
    { '<leader>t', group = '[T]oggle' },
    { 'gr', group = 'LSP Actions', mode = { 'n' } },
  },
}
