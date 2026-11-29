return {
  "stevearc/oil.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  cmd = "Oil",
  keys = {
    { "-", "<cmd>Oil<cr>", desc = "Open parent directory (Oil)" },
  },
  opts = {
    default_file_explorer = false, -- Leave `nvim .` to neo-tree.
    delete_to_trash = true, -- Move deleted files to the macOS Trash.
    view_options = { show_hidden = true },
    float = { padding = 4 },
  },
}
