return {
  "folke/snacks.nvim",

  -- Load before other plugins so that notifier and bigfile are ready first.
  priority = 1000,
  lazy = false,

  opts = {
    picker = {
      enabled = true,
      ui_select = true,
      sources = {
        files = {
          hidden = true,
          -- ignored = false,
        },
        grep = {
          hidden = true,
        },
      },
    },

    bigfile = { enabled = true }, -- Disable heavy features (Treesitter, LSP, ...) for large files.
    quickfile = { enabled = true }, -- Show the file before plugins load with `nvim <file>`.
    notifier = { enabled = true }, -- Pretty vim.notify() popups with history.
    indent = { enabled = true }, -- Indent guides.
    words = { enabled = true }, -- Highlight LSP references of the word under the cursor.
    lazygit = { enabled = true },
    terminal = { enabled = true },
    gitbrowse = { enabled = true }, -- Open the current file / lines on GitHub.
  },

  keys = {
    -- Frequently used
    { "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart find files" },
    { "<C-p>", function() Snacks.picker.files() end, desc = "Find files" },

    -- <leader>f: find
    { "<leader>ff", function() Snacks.picker.files() end, desc = "Find files" },
    { "<leader>fg", function() Snacks.picker.grep() end, desc = "Grep" },
    { "<leader>fw", function() Snacks.picker.grep_word() end, desc = "Grep word / selection", mode = { "n", "x" } },
    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
    { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent files" },
    { "<leader>fh", function() Snacks.picker.help() end, desc = "Help pages" },
    { "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
    { "<leader>fc", function() Snacks.picker.commands() end, desc = "Commands" },
    { "<leader>fd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
    { "<leader>fD", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer diagnostics" },
    { "<leader>fs", function() Snacks.picker.lsp_symbols() end, desc = "LSP symbols" },
    { "<leader>fS", function() Snacks.picker.lsp_workspace_symbols() end, desc = "LSP workspace symbols" },
    { "<leader>fu", function() Snacks.picker.undo() end, desc = "Undo history" },
    { "<leader>f.", function() Snacks.picker.resume() end, desc = "Resume last picker" },
    { "<leader>fp", function() Snacks.picker.pickers() end, desc = "All pickers" },

    -- <leader>g: git
    { "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
    { "<leader>gl", function() Snacks.lazygit.log() end, desc = "Lazygit log" },
    { "<leader>gf", function() Snacks.lazygit.log_file() end, desc = "Lazygit current file history" },
    { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git status (picker)" },
    { "<leader>gL", function() Snacks.picker.git_log() end, desc = "Git log (picker)" },
    { "<leader>gB", function() Snacks.gitbrowse() end, desc = "Git browse (open in browser)", mode = { "n", "v" } },

    -- Terminal (some terminals send <C-/> as <C-_>, so map both)
    { "<c-/>", function() Snacks.terminal() end, desc = "Toggle terminal", mode = { "n", "t" } },
    { "<c-_>", function() Snacks.terminal() end, desc = "which_key_ignore", mode = { "n", "t" } },

    -- Notifications
    { "<leader>n", function() Snacks.notifier.show_history() end, desc = "Notification history" },
    { "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss notifications" },

    -- Jump between LSP references (words)
    { "]]", function() Snacks.words.jump(vim.v.count1) end, desc = "Next reference", mode = { "n", "t" } },
    { "[[", function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev reference", mode = { "n", "t" } },
  },
}
