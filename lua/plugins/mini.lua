return {
  -- 15: auto pairs
  {
    "nvim-mini/mini.pairs",
    version = "*",
    event = "InsertEnter",
    opts = {
      -- Also in the command line (:), but not in terminal mode.
      modes = { insert = true, command = true, terminal = false },
    },
  },

  -- 16: add / delete / replace surroundings
  {
    "nvim-mini/mini.surround",
    version = "*",
    -- Load on first use of these keys (opts.mappings below sets the actual keymaps).
    keys = {
      { "gsa", mode = { "n", "x" }, desc = "Add surrounding" },
      { "gsd", desc = "Delete surrounding" },
      { "gsr", desc = "Replace surrounding" },
      { "gsf", desc = "Find right surrounding" },
      { "gsF", desc = "Find left surrounding" },
      { "gsh", desc = "Highlight surrounding" },
      { "gsn", desc = "Update n_lines" },
    },
    opts = {
      -- Use gs* instead of the default s* to keep s free (built-in, or jump plugins such as flash.nvim).
      mappings = {
        add = "gsa",
        delete = "gsd",
        find = "gsf",
        find_left = "gsF",
        highlight = "gsh",
        replace = "gsr",
        update_n_lines = "gsn",
      },
    },
  },
}
