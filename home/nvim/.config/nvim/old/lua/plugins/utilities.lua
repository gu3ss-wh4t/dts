-- !!! UTILITIES CONFIG !!!
return {
  { --@ Fidget
    'j-hui/fidget.nvim',
    opts = {}
  },
  { --@ Neoclip
    "AckslD/nvim-neoclip.lua",
    dependencies = { {
      'kkharji/sqlite.lua',
      module = 'sqlite'
    }, { 'ibhagwan/fzf-lua' } },
    config = function()
      require('neoclip').setup()
    end,
  },
  { --@ Which-Key
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {},
    keys = { {
      "<leader>?",
      function()
        require("which-key").show({
          global = false
        })
      end,
      desc = "Buffer Local Keymaps"
    } }
  },
  { --@ Trouble
    "folke/trouble.nvim",
    opts = {},
    cmd = "Trouble",
    keys = { {
      "<leader>xx",
      "<cmd>Trouble diagnostics toggle<cr>",
      desc = "Diagnostics (Trouble)"
    }, {
      "<leader>xX",
      "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
      desc = "Buffer Diagnostics (Trouble)"
    }, {
      "<leader>cs",
      "<cmd>Trouble symbols toggle focus=false<cr>",
      desc = "Symbols (Trouble)"
    }, {
      "<leader>cl",
      "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
      desc = "LSP Definitions / references / ... (Trouble)"
    }, {
      "<leader>xL",
      "<cmd>Trouble loclist toggle<cr>",
      desc = "Location List (Trouble)"
    }, {
      "<leader>xQ",
      "<cmd>Trouble qflist toggle<cr>",
      desc = "Quickfix List (Trouble)"
    } }
  },
}
