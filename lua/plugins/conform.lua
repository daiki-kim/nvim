return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = { "ConformInfo", "FormatDisable", "FormatEnable" },

  keys = {
    {
      "<leader>cf",
      function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
      mode = { "n", "v" },
      desc = "Format buffer / selection",
    },
  },

  opts = {
    -- Formatters run in order (e.g. goimports first, then gofumpt).
    formatters_by_ft = {
      lua = { "stylua" },
      go = { "goimports", "gofumpt" },
      python = { "ruff_organize_imports", "ruff_format" },
      javascript = { "prettierd" },
      javascriptreact = { "prettierd" },
      typescript = { "prettierd" },
      typescriptreact = { "prettierd" },
      json = { "prettierd" },
      jsonc = { "prettierd" },
      yaml = { "prettierd" },
      markdown = { "prettierd" },
      html = { "prettierd" },
      css = { "prettierd" },
      scss = { "prettierd" },
      htmldjango = { "djlint" }, -- Django / Jinja2 templates
      terraform = { "terraform_fmt" },
      ["terraform-vars"] = { "terraform_fmt" },
      sh = { "shfmt" },
      bash = { "shfmt" },
      toml = { "taplo" },
      sql = { "sqlfluff" }, -- Dialect (MySQL) is set in ~/.sqlfluff.
      mysql = { "sqlfluff" },
    },

    formatters = {
      djlint = { prepend_args = { "--profile=django" } },
      -- By default sqlfluff only runs when the project has a config file; allow ~/.sqlfluff too.
      sqlfluff = { require_cwd = false },
    },

    -- Format on save unless disabled with :FormatDisable.
    format_on_save = function(bufnr)
      if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
        return
      end
      return { timeout_ms = 1000, lsp_format = "fallback" }
    end,
  },

  init = function()
    -- Use conform for gq as well.
    vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

    -- :FormatDisable disables format on save everywhere, :FormatDisable! only for the current buffer.
    vim.api.nvim_create_user_command("FormatDisable", function(args)
      if args.bang then
        vim.b.disable_autoformat = true
      else
        vim.g.disable_autoformat = true
      end
    end, { desc = "Disable format on save", bang = true })

    vim.api.nvim_create_user_command("FormatEnable", function()
      vim.b.disable_autoformat = false
      vim.g.disable_autoformat = false
    end, { desc = "Enable format on save" })
  end,
}
