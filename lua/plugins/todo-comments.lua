return {
  "folke/todo-comments.nvim",
  event = { "BufReadPost", "BufNewFile" },
  cmd = { "TodoTrouble", "TodoQuickFix" },
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {},
  keys = {
    { "]t", function() require("todo-comments").jump_next() end, desc = "Next todo comment" },
    { "[t", function() require("todo-comments").jump_prev() end, desc = "Prev todo comment" },
    -- todo-comments adds a "todo_comments" picker to snacks and a "todo" mode to Trouble.
    { "<leader>st", function() Snacks.picker.todo_comments() end, desc = "Todo (picker)" },
    { "<leader>xt", "<cmd>Trouble todo toggle<cr>", desc = "Todo (Trouble)" },
  },
}
