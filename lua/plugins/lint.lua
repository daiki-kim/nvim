return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPost", "BufNewFile", "BufWritePost" },
  config = function()
    local lint = require("lint")

    lint.linters_by_ft = {
      go = { "golangcilint" },
      python = { "ruff" },
      javascript = { "eslint_d" },
      javascriptreact = { "eslint_d" },
      typescript = { "eslint_d" },
      typescriptreact = { "eslint_d" },
      terraform = { "tflint" },
      yaml = { "yamllint" },
      htmldjango = { "djlint" }, -- Django / Jinja2 templates
      dockerfile = { "hadolint" },
      markdown = { "markdownlint-cli2" },
      sql = { "sqlfluff" }, -- Dialect (MySQL) is read from ~/.sqlfluff.
      mysql = { "sqlfluff" },
      -- sh / bash: bashls already runs shellcheck. Lua: lua_ls is enough.
    }

    -- Same profile as conform.nvim.
    table.insert(lint.linters.djlint.args, 1, "--profile=django")

    -- eslint_d fails without an ESLint config, so only run it when one exists.
    local eslint_configs = {
      "eslint.config.js",
      "eslint.config.mjs",
      "eslint.config.cjs",
      "eslint.config.ts",
      ".eslintrc",
      ".eslintrc.js",
      ".eslintrc.cjs",
      ".eslintrc.json",
      ".eslintrc.yml",
      ".eslintrc.yaml",
    }
    local function has_eslint_config(bufnr) return vim.fs.root(bufnr, eslint_configs) ~= nil end

    local function try_lint()
      local bufnr = vim.api.nvim_get_current_buf()
      -- Skip read-only buffers such as help or picker windows.
      if not vim.bo[bufnr].modifiable then
        return
      end
      local names = vim.tbl_filter(
        function(name) return name ~= "eslint_d" or has_eslint_config(bufnr) end,
        lint.linters_by_ft[vim.bo[bufnr].filetype] or {}
      )
      if #names > 0 then
        lint.try_lint(names)
      end
    end

    vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
      group = vim.api.nvim_create_augroup("user-lint", { clear = true }),
      callback = try_lint,
    })

    vim.keymap.set("n", "<leader>cL", try_lint, { desc = "Lint buffer" })
  end,
}
