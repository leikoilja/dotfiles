return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = false,
        pyrefly = false,
        ty = {
          mason = false,
        },
      },
    },
  },
}