return {
  "saghen/blink.cmp",
  -- Use release builds so that the prebuilt Rust fuzzy matcher is downloaded.
  version = "1.*",
  dependencies = { "rafamadriz/friendly-snippets" },

  opts = {
    -- <CR> to accept, <C-n>/<C-p> to select, <C-space> to open the menu.
    keymap = { preset = "enter" },
    appearance = { nerd_font_variant = "mono" },
    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 300 },
    },
    signature = { enabled = true },
    sources = {
      default = { "lazydev", "lsp", "path", "snippets", "buffer" },
      providers = {
        lazydev = {
          name = "LazyDev",
          module = "lazydev.integrations.blink",
          score_offset = 100, -- Show lazydev items first.
        },
      },
    },
    fuzzy = { implementation = "prefer_rust_with_warning" },
  },
  -- Let other specs extend sources.default instead of replacing it.
  opts_extend = { "sources.default" },
}
