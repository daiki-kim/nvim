return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    spec = {
      { "<leader>c", group = "code" }, -- LSP, conform
      { "<leader>d", group = "debug" }, -- nvim-dap
      { "<leader>f", group = "find" }, -- snacks.picker
      { "<leader>g", group = "git" }, -- snacks (lazygit)
      { "<leader>h", group = "git hunk" }, -- gitsigns
      { "<leader>m", group = "markdown" }, -- markdown-preview
      { "<leader>s", group = "search" }, -- todo-comments
      { "<leader>t", group = "test" }, -- neotest
      { "<leader>u", group = "ui" }, -- snacks (notifications)
      { "<leader>x", group = "diagnostics / quickfix" }, -- trouble
      { "gs", group = "surround" }, -- mini.surround
    },
  },

  keys = {
    {
      "<leader>?",
      function() require("which-key").show({ global = false }) end,
      desc = "Buffer keymaps (which-key)",
    },
  },
}
