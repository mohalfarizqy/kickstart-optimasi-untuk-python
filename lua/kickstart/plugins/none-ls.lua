return {
  'nvimtools/none-ls.nvim',
  dependencies = {
    'nvimtools/none-ls-extras.nvim',
    'jay-babu/mason-null-ls.nvim',
  },
  config = function()
    local null_ls = require 'null-ls'

    -- 1. Setup Mason-null-ls first to handle automatic installs
    require('mason-null-ls').setup {
      ensure_installed = { 'stylua', 'shfmt', 'ruff', 'gofumpt', 'golines' }, -- Tools to auto-install
      automatic_installation = true,
    }

    -- 2. Setup none-ls with your desired sources
    null_ls.setup {
      sources = {
        -- Standard built-ins
        null_ls.builtins.formatting.stylua,
        null_ls.builtins.formatting.shfmt,
        null_ls.builtins.formatting.gofumpt,
        null_ls.builtins.formatting.golines,
        -- ◍ gofumpt
        -- ◍ goimports
        -- ◍ golines
        -- ◍ gomodifytags
        --
        -- Use none-ls-extras for tools that were removed from core
        require 'none-ls.diagnostics.eslint',
        require 'none-ls.code_actions.eslint',
      },
    }
  end,
}
