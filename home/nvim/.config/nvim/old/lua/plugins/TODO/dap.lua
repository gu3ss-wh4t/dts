-- !!! DAP CONFIG !!!
return {
  { "jay-babu/mason-nvim-dap.nvim" },
  { --@ nvim-dap
    'mfussenegger/nvim-dap',
    config = function()
      local dap, dapui = require("dap"), require("dapui")
      dap.listeners.before.attach.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.launch.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated.dapui_config = function()
        dapui.close()
      end
      dap.listeners.before.event_exited.dapui_config = function()
        dapui.close()
      end

      dap.adapters.lldb = {
        type = 'executable',
        command = '/usr/bin/codelldb',
        name = "lldb"
      }

      dap.configurations.rust = { {
        name = "Launch Rust Program",
        type = "lldb",
        request = "launch",
        program = function()
          return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/target/debug/your_program_name')
        end,
        cwd = '${workspaceFolder}',
        stopOnEntry = false
      } }

      vim.keymap.set('n', '<F5>', dap.continue)          -- Start or continue debugging
      vim.keymap.set('n', '<F10>', dap.step_over)        -- Step over
      vim.keymap.set('n', '<F11>', dap.step_into)        -- Step into
      vim.keymap.set('n', '<F12>', dap.step_out)         -- Step out
      vim.keymap.set('n', '<F9>', dap.toggle_breakpoint) -- Toggle breakpoint

      vim.keymap.set("n", "<Leader>dl", dap.step_into, {
        desc = "Debugger step into"
      })
      vim.keymap.set("n", "<Leader>dj", dap.step_over, {
        desc = "Debugger step over"
      })
      vim.keymap.set("n", "<Leader>dk", dap.step_out, {
        desc = "Debugger step out"
      })
      vim.keymap.set("n", "<Leader>dc", dap.continue, {
        desc = "Debugger continue"
      })
      vim.keymap.set("n", "<Leader>db", dap.toggle_breakpoint, {
        desc = "Debugger toggle breakpoint"
      })
      vim.keymap.set("n", "<Leader>dd", dap.set_breakpoint, {
        desc = "Debugger set conditional breakpoint"
      })
      vim.keymap.set("n", "<Leader>de", dap.terminate, {
        desc = "Debugger reset"
      })
      vim.keymap.set("n", "<Leader>dr", dap.run_last, {
        desc = "Debugger run last"
      })
    end
  },
  { --@ nvim-dap-ui
    'rcarriga/nvim-dap-ui',
    dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
    config = function()
      require("dapui").setup()
    end
  },
}
