-- Core Neovim options. See `:help option-list`.

vim.loader.enable() -- cache compiled Lua modules for faster startup

-- Leader must be set before any plugin keymaps are created
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if a Nerd Font is installed and selected in the terminal
vim.g.have_nerd_font = true

local o = vim.o
o.number = true
o.relativenumber = true
o.mouse = 'a'
o.showmode = false -- the statusline already shows the mode
vim.schedule(function() o.clipboard = 'unnamedplus' end) -- sync with OS clipboard (deferred: slow on startup)
o.breakindent = true
o.undofile = true
o.ignorecase = true -- case-insensitive search...
o.smartcase = true -- ...unless it contains capitals or \C
o.signcolumn = 'yes'
o.updatetime = 250
o.timeoutlen = 300
o.splitright = true
o.splitbelow = true
o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
o.inccommand = 'split' -- live preview of :substitute
o.cursorline = true
o.scrolloff = 10
o.confirm = true -- ask to save instead of failing on :q with unsaved changes

-- Diagnostics
vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },
  virtual_text = true, -- text at the end of the line
  virtual_lines = false, -- or: text underneath the line
  -- Auto open the float when jumping with [d / ]d
  jump = {
    on_jump = function(_, bufnr) vim.diagnostic.open_float { bufnr = bufnr, scope = 'cursor', focus = false } end,
  },
}
