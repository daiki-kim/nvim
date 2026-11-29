return {
  { "mason-org/mason.nvim", opts = {} },

  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
    opts = {
      ensure_installed = {
        "lua_ls", -- Lua
        "gopls", -- Go
        "pyright", -- Python
        "ts_ls", -- JavaScript / TypeScript
        "terraformls", -- Terraform / HCL
        "yamlls", -- YAML
        "jsonls", -- JSON
        "bashls", -- sh / bash
        "html", -- HTML (and Django / Jinja templates, see below)
        "cssls", -- CSS / SCSS / Less
        "dockerls", -- Dockerfile
        "marksman", -- Markdown
        "taplo", -- TOML (pyproject.toml, etc.)
        "sqls", -- SQL (table / column completion needs a DB connection config)
      },
      -- Enable every installed server automatically (no vim.lsp.enable() needed).
      automatic_enable = true,
    },
  },

  -- Non-LSP tools used by conform, nvim-lint, nvim-dap and neotest.
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      ensure_installed = {
        -- Formatters (conform.nvim; taplo is installed as an LSP above)
        "stylua",
        "goimports",
        "gofumpt",
        "ruff",
        "prettierd",
        "shfmt",
        -- Formatter + linter (conform.nvim, nvim-lint)
        "djlint",
        "sqlfluff",
        -- Linters (nvim-lint; shellcheck is used by bashls)
        "golangci-lint",
        "eslint_d",
        "tflint",
        "yamllint",
        "shellcheck",
        "hadolint",
        "markdownlint-cli2",
        -- Debuggers (nvim-dap)
        "delve",
        "debugpy",
        -- Test runner (neotest)
        "gotestsum",
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    dependencies = { "saghen/blink.cmp", "b0o/SchemaStore.nvim" },
    config = function()
      -- Tell every server what blink.cmp supports.
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      -- Types for the `vim` global and the Neovim API come from lazydev.nvim.
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            completion = { callSnippet = "Replace" },
          },
        },
      })

      -- Use SchemaStore schemas instead of the server's own catalog.
      vim.lsp.config("yamlls", {
        settings = {
          yaml = {
            schemaStore = { enable = false, url = "" },
            schemas = require("schemastore").yaml.schemas(),
          },
        },
      })
      vim.lsp.config("jsonls", {
        settings = {
          json = {
            schemas = require("schemastore").json.schemas(),
            validate = { enable = true },
          },
        },
      })

      -- Also attach the HTML server to Django / Jinja templates.
      vim.lsp.config("html", {
        filetypes = { "html", "htmldjango" },
      })

      -- Other servers use the nvim-lspconfig defaults.

      -- virtual_text is off by default since Neovim 0.11.
      vim.diagnostic.config({
        virtual_text = { spacing = 2, source = "if_many" },
        severity_sort = true,
        underline = true,
        update_in_insert = false,
        float = { border = "rounded", source = true },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = "E",
            [vim.diagnostic.severity.WARN] = "W",
            [vim.diagnostic.severity.INFO] = "I",
            [vim.diagnostic.severity.HINT] = "H",
          },
        },
      })

      -- Only keymaps that Neovim does not provide by default (K, grn, gra, grr, gri, ]d, [d).
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user-lsp-attach", { clear = true }),
        callback = function(ev)
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = "LSP: " .. desc })
          end
          map("n", "gd", vim.lsp.buf.definition, "Go to definition")
          map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
          map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("n", "<leader>cr", vim.lsp.buf.rename, "Rename")
          map("n", "<leader>ch", function()
            local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
            vim.lsp.inlay_hint.enable(not enabled, { bufnr = ev.buf })
          end, "Toggle inlay hints")
        end,
      })
    end,
  },
}
