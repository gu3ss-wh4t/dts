-- !!! LSP CONFIG !!!
return {
  { --@ Treesitter
    -- Highlight, edit, and navigate code
    "nvim-treesitter/nvim-treesitter",
    event = "VeryLazy",
    build = ":TSUpdate",
    main = "nvim-treesitter.config", -- Sets main module to use for opts
    cmd = { "TSUpdateSync", "TSUpdate", "TSInstall" },
    dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
    opts = {
      ensure_installed = { "bash", "c", "diff", "html", "lua", "luadoc", "markdown", "markdown_inline", "query", "vim",
        "vimdoc", "rust", "regex", "php", "yaml" },
      -- Autoinstall languages that are not installed
      auto_install = true,
      highlight = {
        enable = true,
        -- Some languages depend on vim"s regex highlighting system (such as Ruby) for indent rules.
        --  If you are experiencing weird indenting issues, add the language to
        --  the list of additional_vim_regex_highlighting and disabled languages for indent.
        additional_vim_regex_highlighting = { "ruby" }
      },
      indent = {
        enable = true,
        disable = { "ruby" }
      },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<M-space>", -- set to `false` to disable one of the mappings
          node_incremental = "<M-space>",
          scope_incremental = false,
          node_decremental = "<Backspace>"
        }
      },
      textobjects = {
        select = {
          enable = true,

          -- Automatically jump forward to textobj, similar to targets.vim
          lookahead = true,

          keymaps = {
            -- You can use the capture groups defined in textobjects.scm
            ["af"] = {
              query = "@function.outer",
              desc = "Select outer part of a function region"
            },
            ["if"] = {
              query = "@function.inner",
              desc = "Select inner part of a function region"
            },
            ["ac"] = {
              query = "@class.outer",
              desc = "Select outer part of a class region"
            },
            ["ic"] = {
              query = "@class.inner",
              desc = "Select inner part of a class region"
            },
            -- You can also use captures from other query groups like `locals.scm`
            ["as"] = {
              query = "@local.scope",
              query_group = "locals",
              desc = "Select language scope"
            }
          }
        },
        swap = {
          enable = true,
          swap_next = {
            ["<leader>xs"] = {
              query = "@parameter.inner",
              desc = "Swap the node under the cursor with the next"
            }
          },
          swap_previous = {
            ["<leader>xS"] = {
              query = "@parameter.inner",
              desc = "swap the node under the cursor with the previous"
            }
          }
        }
      }
    }
    -- There are additional nvim-treesitter modules that you can use to interact
    -- with nvim-treesitter. You should go explore a few and see what interests you:
    --
    --    - Incremental selection: Included, see `:help nvim-treesitter-incremental-selection-mod`
    --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
    --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
  },
  { --@ Conform Formatter
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        -- Conform will run multiple formatters sequentially
        python = { "stylua", "black" },
        -- You can customize some of the format options for the filetype (:help conform.format)
        rust = {
          "rustfmt",
          lsp_format = "fallback"
        },
        -- Conform will run the first available formatter
        javascript = {
          "prettierd",
          "prettier",
          stop_after_first = true
        }
      }
    }
  },
  { --@ Blink
    -- For some reason the config below fixed some lua warnings...
    'saghen/blink.cmp',
    event = 'InsertEnter',
    version = '1.*',
    dependencies = { -- Snippet Engine
      {              --@ LuaSnip
        'L3MON4D3/LuaSnip',
        version = '2.*',
        build = (function()
          -- Build Step is needed for regex support in snippets.
          -- This step is not supported in many windows environments.
          -- Remove the below condition to re-enable on windows.
          if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
            return
          end
          return 'make install_jsregexp'
        end)(),
        dependencies = { -- `friendly-snippets` contains a variety of premade snippets.
          --    See the README about individual language/framework/plugin snippets:
          --    https://github.com/rafamadriz/friendly-snippets
          { --@ friendly-snippets
            'rafamadriz/friendly-snippets',
            config = function()
              require('luasnip.loaders.from_vscode').lazy_load()
            end
          } },
        opts = {}
      }, 'folke/lazydev.nvim', 'Exafunction/codeium.nvim' },
    --- @module 'blink.cmp'
    --- @type blink.cmp.Config
    opts = {
      keymap = {
        -- 'default' (recommended) for mappings similar to built-in completions
        --   <c-y> to accept ([y]es) the completion.
        --    This will auto-import if your LSP supports it.
        --    This will expand snippets if the LSP sent a snippet.
        -- 'super-tab' for tab to accept
        -- 'enter' for enter to accept
        -- 'none' for no mappings
        --
        -- For an understanding of why the 'default' preset is recommended,
        -- you will need to read `:help ins-completion`
        --
        -- No, but seriously. Please read `:help ins-completion`, it is really good!
        --
        -- All presets have the following mappings:
        -- <tab>/<s-tab>: move to right/left of your snippet expansion
        -- <c-space>: Open menu or open docs if already open
        -- <c-n>/<c-p> or <up>/<down>: Select next/previous item
        -- <c-e>: Hide menu
        -- <c-k>: Toggle signature help
        --
        -- See :h blink-cmp-config-keymap for defining your own keymap
        preset = 'default',
        ["<Enter>"] = { "accept", "fallback" }

        -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
        --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
      },

      appearance = {
        nerd_font_variant = 'mono'
      },

      completion = {
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 500
        },
        menu = {
          draw = {
            components = {
              kind_icon = {
                text = function(ctx)
                  local icon = ctx.kind_icon
                  if ctx.item.source_name == "LSP" then
                    local color_item = require("nvim-highlight-colors").format(
                      ctx.item.documentation,
                      { kind = ctx.kind }
                    )
                    if color_item and color_item.abbr ~= "" then
                      icon = color_item.abbr
                    end
                  end
                  return icon .. ctx.icon_gap
                end,
                highlight = function(ctx)
                  local highlight = "BlinkCmpKind" .. ctx.kind
                  if ctx.item.source_name == "LSP" then
                    local color_item = require("nvim-highlight-colors").format(
                      ctx.item.documentation,
                      { kind = ctx.kind }
                    )
                    if color_item and color_item.abbr_hl_group then
                      highlight = color_item.abbr_hl_group
                    end
                  end
                  return highlight
                end
              }
            }
          }
        }
      },

      sources = {
        default = { 'lsp', 'path', 'snippets', 'lazydev' },
        providers = {
          lazydev = {
            module = 'lazydev.integrations.blink',
            score_offset = 100
          },
          codeium = {
            name = 'Codeium',
            module = 'codeium.blink',
            async = true
          }
        }
      },
      snippets = {
        preset = 'luasnip'
      },
      fuzzy = {
        implementation = 'prefer_rust_with_warning'
      },
      signature = {
        enabled = true
      }
    }
  },
  { --@ nvim-lspconfig
    'neovim/nvim-lspconfig',
    event = "VeryLazy",
    dependencies = {
      'mason-org/mason.nvim',
      'mason-org/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',
      'j-hui/fidget.nvim', 'saghen/blink.cmp'
    },
    config = function()
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('kickstart-lsp-attach', {
          clear = true
        }),
        callback = function(event)
          local map = function(keys, func, desc, mode)
            mode = mode or 'n'
            vim.keymap.set(mode, keys, func, {
              buffer = event.buf,
              desc = 'LSP: ' .. desc
            })
          end

          map('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')


          map(
            '<leader>ca',
            vim.lsp.buf.code_action,
            '[C]ode [A]ction',
            { 'n', 'x' }
          )

          map(
            '<leader>cd',
            vim.lsp.buf.hover,
            '[C]ode [D]ocumentation',
            { 'n', 'x' }
          )

          map('gr', function()
            Snacks.picker.lsp_references()
          end, '[G]oto [R]eferences')

          map('gI', function()
            Snacks.picker.lsp_implementations()
          end, '[G]oto [I]mplementation')

          map('gd', function()
            Snacks.picker.lsp_definitions()
          end, '[G]oto [D]efinition')

          map('gD', function()
            Snacks.picker.lsp_declarations()
          end, '[G]oto [D]eclaration')

          map('<leader>ds', function()
            Snacks.picker.lsp_symbols()
          end, 'Open [D]ocument [S]ymbols')

          map('<leader>ws', function()
            Snacks.picker.lsp_workspace_symbols()
          end, 'Open [W]orkspace [S]ymbols')

          map('gt', function()
            Snacks.picker.lsp_type_definitions()
          end, '[G]oto [T]ype Definition')

          local function client_supports_method(client, method, bufnr)
            if vim.fn.has 'nvim-0.11' == 1 then
              return client:supports_method(method, bufnr)
            else
              return client.supports_method(method, {
                bufnr = bufnr
              })
            end
          end

          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client_supports_method(
                client,
                vim.lsp.protocol.Methods.textDocument_documentHighlight,
                event.buf
              ) then
            local highlight_augroup = vim.api.nvim_create_augroup(
              'kickstart-lsp-highlight', { clear = false }
            )

            vim.api.nvim_create_autocmd(
              {
                'CursorHold', 'CursorHoldI'
              },
              {
                buffer = event.buf,
                group = highlight_augroup,
                callback = vim.lsp.buf.document_highlight
              })

            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.clear_references
            })

            vim.api.nvim_create_autocmd('LspDetach', {
              group = vim.api.nvim_create_augroup('kickstart-lsp-detach', {
                clear = true
              }),
              callback = function(event2)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds {
                  group = 'kickstart-lsp-highlight',
                  buffer = event2.buf
                }
              end
            })
          end

          if client and client_supports_method(
                client,
                vim.lsp.protocol.Methods.textDocument_inlayHint,
                event.buf
              ) then
            map('<leader>th', function()
              vim.lsp.inlay_hint.enable(
                not vim.lsp.inlay_hint.is_enabled {
                  bufnr = event.buf
                })
            end, '[T]oggle Inlay [H]ints')
          end
        end
      })

      vim.diagnostic.config {
        severity_sort = true,
        float = {
          border = 'rounded',
          source = 'if_many'
        },
        signs = vim.g.have_nerd_font and {
          text = {
            [vim.diagnostic.severity.ERROR] = ' ',
            [vim.diagnostic.severity.WARN] = ' ',
            [vim.diagnostic.severity.INFO] = ' ',
            [vim.diagnostic.severity.HINT] = ' '
          }
        } or {},
        virtual_text = {
          source = 'if_many',
          spacing = 2,
          format = function(diagnostic)
            local diagnostic_message = {
              [vim.diagnostic.severity.ERROR] = diagnostic.message,
              [vim.diagnostic.severity.WARN] = diagnostic.message,
              [vim.diagnostic.severity.INFO] = diagnostic.message,
              [vim.diagnostic.severity.HINT] = diagnostic.message
            }
            return diagnostic_message[diagnostic.severity]
          end
        }
      }

      local capabilities = require('blink.cmp').get_lsp_capabilities()
      local servers = {
        lua_ls = {
          settings = {
            Lua = {
              completion = {
                callSnippet = 'Replace'
              },
              runtime = {
                version = "LuaJIT"
              },
              diagnostics = {
                globals = { "vim" },
                disable = { 'missing-fields', 'undefined-field' }
              },
              workspace = {
                library = vim.api.nvim_get_runtime_file("", true)
              },
              telemetry = {
                enable = false
              }
            }
          }
        }
      }

      for name, config in pairs(servers) do
        local config = config or {}
        config.capabilities = vim.tbl_deep_extend(
          'force',
          {},
          capabilities,
          config.capabilities or {}
        )
        vim.lsp.config(name, config)
      end
    end
  },
}
