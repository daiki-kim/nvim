return {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-neotest/nvim-nio",
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    { "fredrikaverpil/neotest-golang", version = "*" },
    "nvim-neotest/neotest-python",
  },
  keys = {
    -- Run
    { "<leader>tn", function() require("neotest").run.run() end, desc = "Run nearest test" },
    { "<leader>tt", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Run file" },
    { "<leader>tA", function() require("neotest").run.run(vim.uv.cwd()) end, desc = "Run all tests" },
    { "<leader>tl", function() require("neotest").run.run_last() end, desc = "Run last" },
    { "<leader>td", function() require("neotest").run.run({ strategy = "dap" }) end, desc = "Debug nearest test" },
    { "<leader>tS", function() require("neotest").run.stop() end, desc = "Stop" },

    -- Results
    { "<leader>ts", function() require("neotest").summary.toggle() end, desc = "Toggle summary" },
    {
      "<leader>to",
      function() require("neotest").output.open({ enter = true, auto_close = true }) end,
      desc = "Show output",
    },
    { "<leader>tO", function() require("neotest").output_panel.toggle() end, desc = "Toggle output panel" },
    { "<leader>tw", function() require("neotest").watch.toggle(vim.fn.expand("%")) end, desc = "Toggle watch" },
  },
  config = function()
    require("neotest").setup({
      -- Adapters are functions: call them with their options.
      adapters = {
        require("neotest-golang")({ runner = "gotestsum" }), -- gotestsum is installed by Mason.
        require("neotest-python")({
          runner = "pytest",
          dap = { justMyCode = false }, -- Also step into library code when debugging.
        }),
      },
      diagnostic = { enabled = true }, -- Show failure messages as diagnostics.
      status = { virtual_text = true }, -- Show pass / fail next to each test.
    })
  end,
}
