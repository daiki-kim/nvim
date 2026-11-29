return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      theme = "auto",
      globalstatus = true,
    },

    extensions = {
      "lazy",
      "mason",
      "neo-tree",
      "oil",
      "trouble",
      "nvim-dap-ui",
      "quickfix",
    },
  },
}
