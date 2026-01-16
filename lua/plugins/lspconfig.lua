return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function ()
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          diagnostics = {
            globals = { "vim" },  -- treat 'vim' as a known global
          },
          workspace = {
            -- directories to include so the LSP can parse your Lua modules
            library = {
              vim.api.nvim_get_runtime_file("", true),  -- Neovim runtime
              vim.fn.stdpath("config") .. "/lua",       -- your nvim config Lua
            },
            checkThirdParty = false, -- optional: disable warnings for other Lua libs
          },
          telemetry = {
            enable = false,  -- optional: disable telemetry
          },
        },
      },
    })

    -- vim.lsp.config("typescript-language-server", {
    --   settings = {
    --   }
    -- })
  end
}

