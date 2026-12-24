-- !!! MARKDOWN CONFIG !!!
return {
  { --@ Render Markdown
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
    opts = {
      render_modes = true,
      completions = {
        lsp = {
          enabled = true
        }
      },
      file_types = { 'markdown', 'vimwiki' },
      heading = {
        icons = false,
        position = 'inline',
        width = 'block',
        left_margin = 0.5,
        left_pad = 0.2,
        right_pad = 0.2

      }
    },
    vim.treesitter.language.register('markdown', 'vimwiki')
  },

}
