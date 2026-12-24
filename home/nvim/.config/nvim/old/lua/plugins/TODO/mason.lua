-- !!! MASON CONFIG !!!
return {
  { --@ Mason
    'mason-org/mason.nvim',
    opts = {
      ui = {
        icons = {
          package_installed = "󱢺",
          package_pending = "󰚰",
          package_uninstalled = "󱢻"
        }
      }
    }
  },
  { --@ Mason LSP Config
    "mason-org/mason-lspconfig.nvim",
    opts = {
      automatic_enable = true,
      ensure_installed = {}
    },
    dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" }
  },
  { --@ Mason null-ls
    "jay-babu/mason-null-ls.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "williamboman/mason.nvim", "nvimtools/none-ls.nvim" },
    opts = {
      ensure_installed = { "clippy", "pylint", "cppcheck", "markdownlint", "pyright", "clangd", "prettierd", "prettier",
        "black", "codelldb", "rust_analyzer", "stylua", "lual" }
    }
  },
  { --@ Mason Tool Installer
    'WhoIsSethDaniel/mason-tool-installer.nvim',
    opts = {
      ensure_installed = {},
      auto_update = true,
      run_on_start = true,
      debounce_hours = 5,
      integrations = {
        ['mason-lspconfig'] = true,
        ['mason-null-ls'] = true,
        ['mason-nvim-dap'] = true
      }
    }
  },
}
