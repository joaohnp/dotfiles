return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          mason = false,
          autostart = false,
        },
        ty = {
          mason = true,
          autostart = true,
          -- Adicione configurações específicas do ty aqui
          settings = {
            ty = {
              -- Controla o escopo dos diagnósticos (openFilesOnly ou workspace)
              diagnosticMode = "workspace",
              -- Mostra erros de sintaxe
              showSyntaxErrors = true,
              -- Configurações de inlay hints
              inlayHints = {
                variableTypes = true,
                callArgumentNames = true,
              },
              -- Configurações de completions
              completions = {
                autoImport = true,
              },
            },
          },
        },
      },
    },
  },
}
