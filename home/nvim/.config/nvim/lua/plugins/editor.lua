-- !!! EDITOR CONFIG !!!
return {
  { --@ Colorcolumn
    "m4xshen/smartcolumn.nvim",
    opts = {
      colorcolumn = "80",
      disabled_filetypes = {
        "help",
        "text",
        "markdown",
        "NvimTree",
        "lazy",
        "mason",
        "checkhealth",
        "lspinfo",
        "noice",
        "Trouble",
        "fish",
        "zsh"
      },
      scope = "file",
    }
  },
  { --@ Highlight-colors
    'brenoprata10/nvim-highlight-colors',
    config = function()
      require("nvim-highlight-colors").setup {
        render = 'foreground'
      }
    end
  },

}
