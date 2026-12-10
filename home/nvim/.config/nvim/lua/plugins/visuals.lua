return {
  { -- @ Bearded Theme
    "Ferouk/bearded-nvim",
    name = "bearded",
    priority = 1000,
    build = function()
      -- Generate helptags so :h bearded-theme works
      local doc = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy", "bearded", "doc")
      pcall(vim.cmd, "helptags " .. doc)
    end,
    config = function()
      require("bearded").setup({
        flavor = "black-&-amethyst",
        transparent = true,
        bold = true,
        italic = true,
        dim_inactive = true,
        terminal_colors = true,
        vim.cmd.colorscheme("bearded")
      })
    end
  }, }
