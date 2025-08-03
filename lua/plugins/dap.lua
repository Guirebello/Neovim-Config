return {
  -- 1) Mason‑DAP bridge: auto‑install & setup adapters
  {
    "jay-babu/mason-nvim-dap.nvim",
    dependencies = { "mason.nvim", "mfussenegger/nvim-dap" },
    opts = {
      ensure_installed = { "js-debug-adapter" },
      automatic_setup = true,
      -- you can also add handlers here to override per‑adapter setup
      handlers = {},
    },
  },

  -- 2) Core DAP engine + UI helpers
  {
    "mfussenegger/nvim-dap",
    event = "VeryLazy",
    dependencies = {
      "nvim-neotest/nvim-nio", -- required by nvim-dap-ui
      "rcarriga/nvim-dap-ui", -- floating windows, sidebar, etc.
      "theHamsta/nvim-dap-virtual-text", -- inline variable values
    },
    config = function()
      -- dap-ui must be set up *after* dap is loaded
      require("dapui").setup()
      require("nvim-dap-virtual-text").setup()
    end,
  },
  keys = {
    -- breakpoints
    {
      "<leader>db",
      function()
        require("dap").toggle_breakpoint()
      end,
      desc = "DAP: Toggle Breakpoint",
    },
    {
      "<leader>dB",
      function()
        require("dap").set_breakpoint(vim.fn.input("Condition: "))
      end,
      desc = "DAP: Conditional Breakpoint",
    },

    -- run / step
    {
      "<leader>dc",
      function()
        require("dap").continue()
      end,
      desc = "DAP: Continue / Launch",
    },
    {
      "<leader>dC",
      function()
        require("dap").run_to_cursor()
      end,
      desc = "DAP: Run to Cursor",
    },
    {
      "<leader>di",
      function()
        require("dap").step_into()
      end,
      desc = "DAP: Step Into",
    },
    {
      "<leader>dO",
      function()
        require("dap").step_over()
      end,
      desc = "DAP: Step Over",
    },
    {
      "<leader>do",
      function()
        require("dap").step_out()
      end,
      desc = "DAP: Step Out",
    },
    {
      "<leader>dp",
      function()
        require("dap").pause()
      end,
      desc = "DAP: Pause",
    },

    -- repl / session
    {
      "<leader>dr",
      function()
        require("dap").repl.toggle()
      end,
      desc = "DAP: Toggle REPL",
    },
    {
      "<leader>dt",
      function()
        require("dap").terminate()
      end,
      desc = "DAP: Terminate Session",
    },

    -- ui / eval
    {
      "<leader>du",
      function()
        require("dapui").toggle()
      end,
      desc = "DAP: Toggle UI",
    },
    {
      "<leader>de",
      function()
        require("dapui").eval()
      end,
      mode = { "n", "v" },
      desc = "DAP: Evaluate",
    },
    {
      "<leader>dw",
      function()
        require("dapui").float_element("scopes")
      end,
      desc = "DAP: Show Scopes",
    },
  },
}
