-- Telescope: fuzzy finder for files, grep, buffers, help, LSP...
-- Inside a picker: <C-/> (insert) or ? (normal) lists its keymaps.
local plugins = {
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/nvim-telescope/telescope-ui-select.nvim',
}
if vim.fn.executable 'make' == 1 then table.insert(plugins, 'https://github.com/nvim-telescope/telescope-fzf-native.nvim') end
vim.pack.add(plugins)

require('telescope').setup {
  pickers = {
    find_files = { hidden = true, file_ignore_patterns = { '^.git/' } },
    live_grep = { additional_args = { '--hidden', '--glob', '!.git/' } },
  },
  extensions = {
    ['ui-select'] = { require('telescope.themes').get_dropdown() },
  },
}
pcall(require('telescope').load_extension, 'fzf')
pcall(require('telescope').load_extension, 'ui-select')

local builtin = require 'telescope.builtin'
local map = function(lhs, rhs, desc, mode) vim.keymap.set(mode or 'n', lhs, rhs, { desc = desc }) end

-- LazyVim-style
map('<leader><leader>', builtin.find_files, 'Find files')
map('<leader>ff', builtin.find_files, '[F]ind [F]iles')
map('<leader>fr', builtin.oldfiles, '[F]ind [R]ecent files')
map('<leader>fb', builtin.buffers, '[F]ind [B]uffers')
map('<leader>,', builtin.buffers, 'Switch buffer')
map('<leader>fg', builtin.git_files, '[F]ind [G]it files')
map('<leader>fc', function() builtin.find_files { cwd = vim.fn.stdpath 'config', follow = true } end, '[F]ind [C]onfig file')
map('<leader>/', builtin.live_grep, 'Grep')
map('<leader>:', builtin.command_history, 'Command history')
map('<leader>uC', builtin.colorscheme, 'Colorscheme with preview')

-- <leader>s = search
map('<leader>sh', builtin.help_tags, '[S]earch [H]elp')
map('<leader>sk', builtin.keymaps, '[S]earch [K]eymaps')
map('<leader>sf', builtin.find_files, '[S]earch [F]iles')
map('<leader>sw', builtin.grep_string, '[S]earch current [W]ord', { 'n', 'v' })
map('<leader>sg', builtin.live_grep, '[S]earch by [G]rep')
map('<leader>sd', builtin.diagnostics, '[S]earch [D]iagnostics')
map('<leader>sr', builtin.resume, '[S]earch [R]esume')
map('<leader>s.', builtin.oldfiles, '[S]earch recent files')
map('<leader>sc', builtin.commands, '[S]earch [C]ommands')
map('<leader>sb', builtin.current_buffer_fuzzy_find, '[S]earch [B]uffer lines')
map('<leader>sm', builtin.marks, '[S]earch [M]arks')
map('<leader>sp', builtin.builtin, '[S]earch telescope [P]ickers')
map('<leader>s/', function() builtin.live_grep { grep_open_files = true, prompt_title = 'Live Grep in Open Files' } end, '[S]earch [/] in open files')
