-- !!! INTERFACE CONFIG !!!
return {
  { --@ Bufferline
    --TODO Configure bufferline
    "willothy/nvim-cokeline",
    dependencies = {
      "nvim-tree/nvim-web-devicons", -- If you want devicons
      "stevearc/resession.nvim"      -- Optional, for persistent history
    },
    config = true
  },
  { --@ Dropbar
    'Bekaboo/dropbar.nvim',
    -- optional, but required for fuzzy finder support
    dependencies = {
      'nvim-telescope/telescope-fzf-native.nvim',
      build = 'make'
    },
    config = function()
      local dropbar_api = require('dropbar.api')
      vim.keymap.set('n', '<Leader>;', dropbar_api.pick, {
        desc = 'Pick symbols in winbar'
      })
      vim.keymap.set('n', '[;', dropbar_api.goto_context_start, {
        desc = 'Go to start of current context'
      })
      vim.keymap.set('n', '];', dropbar_api.select_next_context, {
        desc = 'Select next context'
      })
      -- Replacement for Neovim's builtin vim.ui.select menu
      vim.ui.select = require('dropbar.utils.menu').select
    end
  },
  { --@ LuaLine with a theme
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      globalstatus = true
      local lualine = require('lualine')
      local colors = {
        bg = '#000000',
        fg = '#aa90e1',
        yellow = '#e4d729',
        cyan = '#59f6ff',
        darkblue = '#4a72c2',
        green = '#65be9d',
        orange = '#ff7800',
        violet = '#7aa2f7',
        magenta = '#bb9af7',
        blue = '#02a6ff',
        red = '#ff0586'
      }

      local conditions = {
        buffer_not_empty = function()
          return vim.fn.empty(vim.fn.expand('%:t')) ~= 1
        end,
        hide_in_width = function()
          return vim.fn.winwidth(0) > 80
        end,
        check_git_workspace = function()
          local filepath = vim.fn.expand('%:p:h')
          local gitdir = vim.fn.finddir('.git', filepath .. ';')
          return gitdir and #gitdir > 0 and #gitdir < #filepath
        end
      }

      -- Config
      local config = {
        options = {
          component_separators = '',
          section_separators = '',
          theme = {
            normal = {
              c = {
                fg = colors.fg,
                bg = colors.bg
              }
            },
            inactive = {
              c = {
                fg = colors.fg,
                bg = colors.bg
              }
            }
          }
        },
        sections = {
          -- Remove the defaults
          lualine_a = {},
          lualine_b = {},
          lualine_y = {},
          lualine_z = {},
          -- Filled later
          lualine_c = {},
          lualine_x = {}
        },
        inactive_sections = {
          -- Remove the defaults
          lualine_a = {},
          lualine_b = {},
          lualine_y = {},
          lualine_z = {},
          lualine_c = {},
          lualine_x = {}
        }
      }

      -- Inserts a component in lualine_c at left section
      local function ins_left(component)
        table.insert(config.sections.lualine_c, component)
      end

      -- Inserts a component in lualine_x at right section
      local function ins_right(component)
        table.insert(config.sections.lualine_x, component)
      end

      ins_left {
        function()
          return ''
        end,
        color = {
          fg = colors.orange
        }, -- Sets highlighting of component
        padding = {
          left = 0,
          right = 1
        }
      }

      ins_left {
        -- mode component
        function()
          return '󰋟'
        end,
        color = function()
          local mode_color = {
            n = colors.red,
            i = colors.green,
            v = colors.blue,
            [''] = colors.blue,
            V = colors.blue,
            c = colors.magenta,
            no = colors.red,
            s = colors.orange,
            S = colors.orange,
            [''] = colors.orange,
            ic = colors.yellow,
            R = colors.violet,
            Rv = colors.violet,
            cv = colors.red,
            ce = colors.red,
            r = colors.cyan,
            rm = colors.cyan,
            ['r?'] = colors.cyan,
            ['!'] = colors.red,
            t = colors.red
          }
          return {
            fg = mode_color[vim.fn.mode()]
          }
        end,
        padding = {
          left = 0,
          right = 0
        }
      }

      ins_left {
        'filesize',
        cond = conditions.buffer_not_empty
      }

      ins_left {
        'filename',
        cond = conditions.buffer_not_empty,
        color = {
          fg = colors.violet,
          gui = 'italic'
        }
      }

      ins_left { 'location' }

      ins_left {
        'progress',
        color = {
          fg = colors.fg,
          gui = 'bold'
        }
      }

      ins_left {
        'diagnostics',
        sources = { 'nvim_diagnostic' },
        symbols = {
          error = ' ',
          warn = ' ',
          info = ' '
        },
        diagnostics_color = {
          error = {
            fg = colors.red
          },
          warn = {
            fg = colors.orange
          },
          info = {
            fg = colors.cyan
          }
        }
      }

      -- -- Insert mid section aka empty space
      -- ins_left {function()
      --   return '%='
      -- end}

      ins_right {
        -- LSP
        function()
          local msg = 'MissingLSP'
          local buf_ft = vim.api.nvim_get_option_value('filetype', {
            buf = 0
          })
          local clients = vim.lsp.get_clients()
          if next(clients) == nil then
            return msg
          end
          for _, client in ipairs(clients) do
            local filetypes = client.config.filetypes
            if filetypes and vim.fn.index(filetypes, buf_ft) ~= -1 then
              return client.name
            end
          end
          return msg
        end,
        -- icon = '',
        color = {
          fg = '#a24b00'
        }
      }

      ins_right {
        'o:encoding',
        fmt = string.upper,
        cond = conditions.hide_in_width,
        color = {
          fg = colors.red,
          gui = 'italic'
        }
      }

      ins_right {
        'fileformat',
        fmt = string.upper,
        icons_enabled = true,
        color = {
          fg = colors.cyan
        }
      }

      ins_right {
        'branch',
        icon = '',
        color = {
          fg = colors.magenta,
          gui = 'italic'
        }
      }

      ins_right {
        'diff',
        -- Is it me or the symbol for modified us really weird
        symbols = {
          added = ' ',
          modified = ' ',
          removed = ' '
        },
        diff_color = {
          added = {
            fg = colors.green
          },
          modified = {
            fg = colors.orange
          },
          removed = {
            fg = colors.red
          }
        },
        cond = conditions.hide_in_width
      }

      ins_right {
        function()
          return ''
        end,
        color = {
          fg = colors.orange
        },
        padding = {
          left = 1
        }
      }

      -- Initialize lualine
      lualine.setup(config)
    end
  },

}
