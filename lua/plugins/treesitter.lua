return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    -- Parsers to install.
    -- stylua: ignore
    require("nvim-treesitter").install({
      "bash", "diff", "dockerfile", "gitcommit",
      "go", "gomod", "gosum",
      "hcl", "terraform",
      "javascript", "typescript", "tsx", "json",
      "html", "css", "scss", "htmldjango",
      "lua", "luadoc", "vim", "vimdoc", "query",
      "markdown", "markdown_inline",
      "nginx", "python", "regex", "sql", "toml", "yaml", "zsh",
    })

    -- Enable highlighting, indentation, and folding for filetypes that have a parser.
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang or not pcall(vim.treesitter.start, args.buf, lang) then
          return -- Do nothing if the filetype has no parser.
        end
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
        vim.wo[0][0].foldmethod = "expr"
      end,
    })

    -- Keep all folds open when a file is opened.
    vim.o.foldlevelstart = 99
  end,
}
