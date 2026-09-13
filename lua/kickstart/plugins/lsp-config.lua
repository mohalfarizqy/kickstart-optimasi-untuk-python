return {
  {
    'williamboman/mason-lspconfig.nvim',
    config = function()
      require('mason-lspconfig').setup {
        ensure_installed = {
          'lua_ls',
          'gopls',
          'ruff',
          'pyright',
          'docker_compose_language_service',
          'dockerls',
          'html',
          'templ',
        },
      }
    end,
  },
}
