-- Dashboard: start screen shown when you open nvim without a file.
vim.pack.add { 'https://github.com/nvimdev/dashboard-nvim' }

local logo = [[
███╗   ██╗██╗   ██╗██╗███╗   ███╗
████╗  ██║██║   ██║██║████╗ ████║
██╔██╗ ██║██║   ██║██║██╔████╔██║
██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝
]]

local items = {
  { icon = ' ', desc = 'Find file', key = 'f', action = 'Telescope find_files' },
  { icon = ' ', desc = 'New file', key = 'n', action = 'ene | startinsert' },
  { icon = ' ', desc = 'Recent files', key = 'r', action = 'Telescope oldfiles' },
  { icon = ' ', desc = 'Find text', key = 'g', action = 'Telescope live_grep' },
  { icon = ' ', desc = 'Lazygit', key = 'l', action = 'LazyGit' },
  { icon = ' ', desc = 'Config', key = 'c', action = function() require('telescope.builtin').find_files { cwd = vim.fn.stdpath 'config' } end },
  { icon = '󰒲 ', desc = 'Update plugins', key = 'u', action = function() vim.pack.update() end },
  { icon = ' ', desc = 'Quit', key = 'q', action = 'qa' },
}
for _, item in ipairs(items) do
  item.desc = item.desc .. string.rep(' ', 40 - #item.desc)
  item.key_format = '  %s'
end

require('dashboard').setup {
  theme = 'doom',
  hide = { statusline = false },
  config = {
    header = vim.split(string.rep('\n', 6) .. logo .. '\n', '\n'),
    center = items,
    footer = function() return { '⚡ ' .. #vim.pack.get() .. ' plugins installed' } end,
  },
}
