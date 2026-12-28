require("nvchad.configs.lspconfig").defaults()

local servers = {
  -- Web development
  "html",
  "cssls",
  "ts_ls",
  "emmet_ls",
  "jsonls",

  -- Python
  "pyright",

  -- C / C++
  "clangd",

  -- Rust
  "rust_analyzer",

  -- Go
  "gopls",

  -- Java
  "jdtls",

  -- Lua
  "lua_ls",

  -- Shell
  "bashls",

  -- Markdown
  "marksman",

  -- YAML
  "yamlls",
}

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
