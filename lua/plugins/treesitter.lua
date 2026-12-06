-- Treesitter: syntax highlighting and indentation. Requires the `tree-sitter` CLI.
-- Parsers missing from the list below are installed automatically when you open such a file.
vim.pack.add { { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' } }

local parsers = {
  'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc', 'regex',
  'go', 'gomod', 'gosum', 'gowork',
  'python',
  'rust', 'toml',
  'javascript', 'typescript', 'tsx', 'json', 'yaml',
}
require('nvim-treesitter').install(parsers)

---@param buf integer
---@param language string
local function try_attach(buf, language)
  if not vim.api.nvim_buf_is_valid(buf) then return end
  if not vim.treesitter.language.add(language) then return end

  vim.treesitter.start(buf, language)

  -- Treesitter-based folds (uncomment to enable)
  -- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
  -- vim.wo.foldmethod = 'expr'

  if vim.treesitter.query.get(language, 'indents') ~= nil then vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
end

local available = require('nvim-treesitter').get_available()
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('user-treesitter', { clear = true }),
  callback = function(args)
    local buf = args.buf
    local language = vim.treesitter.language.get_lang(args.match)
    if not language then return end

    if vim.tbl_contains(require('nvim-treesitter').get_installed 'parsers', language) then
      try_attach(buf, language)
    elseif vim.tbl_contains(available, language) then
      require('nvim-treesitter').install(language):await(function() try_attach(buf, language) end)
    else
      try_attach(buf, language)
    end
  end,
})
