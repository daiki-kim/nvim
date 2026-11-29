return {
  "folke/trouble.nvim",
  cmd = "Trouble",
  opts = {}, -- Needed so that lazy.nvim calls require("trouble").setup().
  keys = {
    -- <leader>x: diagnostics / quickfix
    { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
    { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer diagnostics (Trouble)" },
    { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix list (Trouble)" },
    { "<leader>xl", "<cmd>Trouble loclist toggle<cr>", desc = "Location list (Trouble)" },

    -- <leader>c: code (focus=false keeps the cursor in the editor)
    { "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols (Trouble)" },
    {
      "<leader>cl",
      "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
      desc = "LSP definitions / references (Trouble)",
    },
  },
}
