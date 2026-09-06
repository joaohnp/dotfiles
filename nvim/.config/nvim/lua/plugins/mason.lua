-- In ~/.config/nvim/lua/plugins/mason.lua
return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "stylua",
        "shellcheck",
        "shfmt",
        "bash-language-server",
        "gitui",
        "lua-language-server",
        "ruff",
        "ty",
        "tree-sitter-cli",
      },
    },
  },
}
