return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- Load immediately so buffers get Treesitter on startup
  build = ":TSUpdate",
  config = function()
    local ts = require("nvim-treesitter")

    local ensure_installed = {
      "bash",
      "c",
      "cpp",
      "css",
      "dockerfile",
      "go",
      "html",
      "java",
      "javascript",
      "json",
      "lua",
      "luadoc",
      "markdown",
      "markdown_inline",
      "python",
      "query",
      "regex",
      "rust",
      "sql",
      "toml",
      "tsx",
      "typescript",
      "vim",
      "vimdoc",
      "yaml",
    }

    ts.install(ensure_installed)

    -- Enable Treesitter highlighting, indentation, & folding instantly on buffer open
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("TreesitterSetup", { clear = true }),
      callback = function(args)
        local buf = args.buf
        local ft = args.match

        -- Skip special buffers (e.g., lazy, mason, help, terminals)
        if vim.bo[buf].buftype ~= "" then
          return
        end

        local lang = vim.treesitter.language.get_lang(ft) or ft

        -- Auto-install parser if missing and start Treesitter
        local has_parser = pcall(vim.treesitter.language.add, lang)
        if not has_parser then
          pcall(ts.install, { lang })
        end

        -- Instantly start syntax highlighting on the buffer
        if pcall(vim.treesitter.start, buf, lang) then
          -- Enable Treesitter indentation
          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

          -- Enable Treesitter folding (unfolded by default)
          vim.wo[0][0].foldmethod = "expr"
          vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
          vim.wo[0][0].foldlevel = 99
        end
      end,
    })
  end,
}

