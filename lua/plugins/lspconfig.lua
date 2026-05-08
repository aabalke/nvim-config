return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = {
          enabled = false,
      },
      servers = {
        gopls = {
          settings = {
            gopls = {
              analyses = {
                nilness = true,
                unusedparams = true,
                unusedwrite = true,
                useany = true,

                ST1000 = false,
                ST1003 = false,
              },
            },
          },
        },
      },
    },
  },
}
