-- Formatting with conform.nvim. Formats on save, like LazyVim.
--  <leader>cf  format now
--  <leader>uf  toggle format-on-save (global)
--  <leader>uF  toggle format-on-save (this buffer)
vim.pack.add { 'https://github.com/stevearc/conform.nvim' }

require('conform').setup {
  notify_on_error = false,
  format_on_save = function(bufnr)
    local enabled = vim.b[bufnr].autoformat
    if enabled == nil then enabled = vim.g.autoformat ~= false end
    if not enabled then return nil end
    return { timeout_ms = 1000 }
  end,
  default_format_opts = {
    lsp_format = 'fallback', -- use the LSP when no formatter is listed below
  },
  formatters_by_ft = {
    lua = { 'stylua' },
    go = { 'goimports', 'gofumpt' },
    python = { 'ruff_organize_imports', 'ruff_format' },
    rust = { 'rustfmt' },
    javascript = { 'prettierd' },
    javascriptreact = { 'prettierd' },
    typescript = { 'prettierd' },
    typescriptreact = { 'prettierd' },
    json = { 'prettierd' },
    jsonc = { 'prettierd' },
  },
}

vim.keymap.set({ 'n', 'v' }, '<leader>cf', function() require('conform').format { async = true } end, { desc = '[C]ode [F]ormat' })

vim.keymap.set('n', '<leader>uf', function()
  vim.g.autoformat = vim.g.autoformat == false
  vim.notify('Autoformat on save: ' .. (vim.g.autoformat and 'on' or 'off'))
end, { desc = 'Toggle autoformat (global)' })

vim.keymap.set('n', '<leader>uF', function()
  local cur = vim.b.autoformat
  if cur == nil then cur = vim.g.autoformat ~= false end
  vim.b.autoformat = not cur
  vim.notify('Autoformat on save (buffer): ' .. (vim.b.autoformat and 'on' or 'off'))
end, { desc = 'Toggle autoformat (buffer)' })
