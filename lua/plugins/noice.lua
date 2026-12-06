-- Noice: floating command line, nicer messages and notifications (LazyVim-style).
vim.pack.add {
  'https://github.com/folke/noice.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

require('noice').setup {
  lsp = {
    progress = { enabled = false }, -- fidget.nvim already shows LSP progress
    override = {
      ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
      ['vim.lsp.util.stylize_markdown'] = true,
    },
  },
  routes = {
    -- Hide "written" messages and other noisy status lines
    {
      filter = {
        event = 'msg_show',
        any = { { find = '%d+L, %d+B' }, { find = '; after #%d+' }, { find = '; before #%d+' } },
      },
      view = 'mini',
    },
  },
  presets = {
    bottom_search = true, -- classic bottom cmdline for / and ?
    command_palette = true, -- cmdline and popupmenu together
    long_message_to_split = true,
    lsp_doc_border = true,
  },
}

vim.keymap.set('n', '<leader>snl', function() require('noice').cmd 'last' end, { desc = 'Noice last message' })
vim.keymap.set('n', '<leader>snh', function() require('noice').cmd 'history' end, { desc = 'Noice history' })
vim.keymap.set('n', '<leader>snd', function() require('noice').cmd 'dismiss' end, { desc = 'Dismiss all notifications' })
