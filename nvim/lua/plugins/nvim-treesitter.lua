return {
  'nvim-treesitter/nvim-treesitter',
  branch = "main",
  lazy = false,
  build = ':TSUpdate',
  dependencies = {
    "mason-org/mason.nvim",
  },
  config = function()
    local parsers = {
      "bash",
      "diff",
      "html",
      "javascript",
      "jsdoc",
      "json",
      "go",
      "lua",
      "luadoc",
      "markdown",
      "markdown_inline",
      "rust",
      "tsx",
      "typescript",
      "vim",
      "vimdoc",
      "xml",
      "yaml",
    }

    -- if tree-sitter-cli not installed, then install with Mason.nvim
    local mr = require("mason-registry")
    mr.refresh(function()
      local p = mr.get_package("tree-sitter-cli")
      if not p:is_installed() then
        p:install(
          nil,
          nil
        )
      end
    end)

    require('nvim-treesitter').install(parsers)

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
      pattern = parsers,
      callback = function()
        vim.treesitter.start()
        vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
        vim.wo[0][0].foldmethod = 'expr'
      end,
    })
  end,
}
