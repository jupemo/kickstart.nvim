-- LSP: language servers (installed by Mason), keymaps, and LSP progress UI.
-- To add a language: add its server to `servers` below (name from `:help lspconfig-all`),
-- its formatter in formatting.lua and its parser in treesitter.lua.
vim.pack.add {
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/mason-org/mason-lspconfig.nvim',
  'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim',
  'https://github.com/j-hui/fidget.nvim',
}

require('fidget').setup {} -- LSP progress in the corner

---@type table<string, vim.lsp.Config>
local servers = {
  gopls = {},
  pyright = {},
  ruff = {}, -- Python linter (formatting goes through conform)
  rust_analyzer = {},
  vtsls = {}, -- TypeScript / JavaScript
  jsonls = {},
  stylua = {}, -- Lua formatter

  lua_ls = {
    on_init = function(client)
      client.server_capabilities.documentFormattingProvider = false -- stylua formats Lua

      if client.workspace_folders then
        local path = client.workspace_folders[1].name
        if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end
      end

      client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
        runtime = { version = 'LuaJIT', path = { 'lua/?.lua', 'lua/?/init.lua' } },
        workspace = { checkThirdParty = false, library = vim.api.nvim_get_runtime_file('', true) },
      })
    end,
    settings = { Lua = { format = { enable = false } } },
  },
}

-- Extra tools for Mason to install (formatters, linters)
local tools = { 'goimports', 'gofumpt', 'prettierd' }

require('mason').setup {}
require('mason-lspconfig').setup { automatic_enable = false }
require('mason-tool-installer').setup { ensure_installed = vim.list_extend(vim.tbl_keys(servers), tools) }

for name, server in pairs(servers) do
  vim.lsp.config(name, server)
  vim.lsp.enable(name)
end

-- Keymaps and features enabled when a server attaches to a buffer.
-- Neovim's built-in defaults also apply: K (hover), grn, gra, grr, gri, grt, gO, <C-s> (insert: signature).
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('user-lsp-attach', { clear = true }),
  callback = function(event)
    local builtin = require 'telescope.builtin'
    local map = function(keys, func, desc, mode) vim.keymap.set(mode or 'n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc }) end

    -- Telescope pickers
    map('gd', builtin.lsp_definitions, 'Goto Definition')
    map('grd', builtin.lsp_definitions, 'Goto Definition')
    map('grr', builtin.lsp_references, 'Goto References')
    map('gI', builtin.lsp_implementations, 'Goto Implementation')
    map('gri', builtin.lsp_implementations, 'Goto Implementation')
    map('gy', builtin.lsp_type_definitions, 'Goto T[y]pe Definition')
    map('grt', builtin.lsp_type_definitions, 'Goto Type Definition')
    map('gO', builtin.lsp_document_symbols, 'Document Symbols')
    map('gW', builtin.lsp_dynamic_workspace_symbols, 'Workspace Symbols')
    map('<leader>ss', builtin.lsp_document_symbols, '[S]earch [S]ymbols')
    map('<leader>sS', builtin.lsp_dynamic_workspace_symbols, '[S]earch workspace [S]ymbols')

    -- Actions
    map('gD', vim.lsp.buf.declaration, 'Goto Declaration')
    map('grD', vim.lsp.buf.declaration, 'Goto Declaration')
    map('grn', vim.lsp.buf.rename, 'Rename')
    map('<leader>cr', vim.lsp.buf.rename, '[C]ode [R]ename')
    map('gra', vim.lsp.buf.code_action, 'Code Action', { 'n', 'x' })
    map('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction', { 'n', 'x' })

    local client = vim.lsp.get_client_by_id(event.data.client_id)

    -- Highlight references of the word under the cursor when it rests there
    if client and client:supports_method('textDocument/documentHighlight', event.buf) then
      local group = vim.api.nvim_create_augroup('user-lsp-highlight', { clear = false })
      vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, { buffer = event.buf, group = group, callback = vim.lsp.buf.document_highlight })
      vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, { buffer = event.buf, group = group, callback = vim.lsp.buf.clear_references })
      vim.api.nvim_create_autocmd('LspDetach', {
        group = vim.api.nvim_create_augroup('user-lsp-detach', { clear = true }),
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds { group = 'user-lsp-highlight', buffer = event2.buf }
        end,
      })
    end

    -- Toggle inlay hints
    if client and client:supports_method('textDocument/inlayHint', event.buf) then
      map('<leader>th', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end, '[T]oggle Inlay [H]ints')
    end
  end,
})
