# nvim

My Neovim configuration for macOS, managed with [lazy.nvim](https://github.com/folke/lazy.nvim).

## Requirements

- Neovim 0.12+
- Homebrew packages: `ripgrep`, `fd`, `tree-sitter-cli`, `lazygit`
- A C compiler, Node.js, Go and Python 3 (used to build parsers and install tools via Mason)
- A [Nerd Font](https://www.nerdfonts.com/)

## Installation

```sh
git clone https://github.com/daiki-kim/nvim ~/.config/nvim
nvim
```

Plugins install on first launch. Language servers, formatters, linters and debuggers are installed by Mason.

## What's inside

| Area | Plugins |
|---|---|
| Syntax | nvim-treesitter |
| Picker, Git, terminal, notifications | snacks.nvim |
| LSP | mason.nvim, nvim-lspconfig, SchemaStore.nvim, lazydev.nvim |
| Completion | blink.cmp |
| Format / Lint | conform.nvim, nvim-lint |
| Git | gitsigns.nvim |
| Diagnostics list | trouble.nvim, todo-comments.nvim |
| Editing | mini.pairs, mini.surround |
| Files | neo-tree.nvim, oil.nvim |
| Debug / Test | nvim-dap, neotest |
| UI | catppuccin, lualine.nvim, which-key.nvim |

Languages: Python, Go, JavaScript / TypeScript, Lua, Terraform, YAML / JSON, Bash, HTML / CSS, Django / Jinja2 templates, Dockerfile, Markdown, TOML and SQL.

## Layout

```
.
├── init.lua             # Bootstraps lazy.nvim
├── lua/
│   ├── vim-options.lua  # Editor options
│   └── plugins/         # One file per plugin
├── .stylua.toml         # Lua formatting
└── .editorconfig        # Indentation
```

## Keymaps

The leader key is `Space`. Press it and wait to see the available keymaps (which-key).
