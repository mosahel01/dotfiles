local options = {
  formatters_by_ft = {
    -- Lua
    lua = { "stylua" },

    -- Web development
    css = { "prettierd", "prettier", stop_after_first = true },
    scss = { "prettierd", "prettier", stop_after_first = true },
    less = { "prettierd", "prettier", stop_after_first = true },
    html = { "prettierd", "prettier", stop_after_first = true },
    javascript = { "prettierd", "prettier", stop_after_first = true },
    javascriptreact = { "prettierd", "prettier", stop_after_first = true },
    typescript = { "prettierd", "prettier", stop_after_first = true },
    typescriptreact = { "prettierd", "prettier", stop_after_first = true },
    vue = { "prettierd", "prettier", stop_after_first = true },
    svelte = { "prettierd", "prettier", stop_after_first = true },
    astro = { "prettierd", "prettier", stop_after_first = true },
    angular = { "prettierd", "prettier", stop_after_first = true },
    json = { "prettierd", "prettier", stop_after_first = true },
    jsonc = { "prettierd", "prettier", stop_after_first = true },
    graphql = { "prettierd", "prettier", stop_after_first = true },
    yaml = { "prettierd", "prettier", stop_after_first = true },
    markdown = { "prettierd", "prettier", stop_after_first = true },
    ["markdown.mdx"] = { "prettierd", "prettier", stop_after_first = true },
    htmlangular = { "prettierd", "prettier", stop_after_first = true },

    -- Python
    python = { "ruff_fix", "ruff_format" },

    -- Rust
    rust = { "rustfmt" },

    -- Go
    go = { "goimports", "gofmt" },

    -- C / C++
    c = { "clang_format" },
    cpp = { "clang_format" },
    objc = { "clang_format" },
    objcpp = { "clang_format" },
    cuda = { "clang_format" },

    -- Java / JVM
    java = { "google-java-format" },
    kotlin = { "ktlint" },
    scala = { "scalafmt" },
    groovy = { "npm-groovy-lint" },

    -- .NET
    cs = { "csharpier" },
    fsharp = { "fantomas" },

    -- PHP
    php = { "php_cs_fixer" },

    -- Ruby
    ruby = { "rubocop" },

    -- Swift
    swift = { "swiftformat" },

    -- Shell scripting
    sh = { "shfmt" },
    bash = { "shfmt" },
    zsh = { "shfmt" },
    fish = { "fish_indent" },

    -- SQL
    sql = { "sql_formatter" },
    mysql = { "sql_formatter" },
    plsql = { "sql_formatter" },

    -- Data / configuration
    toml = { "taplo" },
    xml = { "xmlformat" },
    xsd = { "xmlformat" },
    xslt = { "xmlformat" },
    ini = { "inifmt" },
    conf = { "inifmt" },

    -- Infrastructure / DevOps
    dockerfile = { "dockerfmt" },
    terraform = { "terraform_fmt" },
    ["terraform-vars"] = { "terraform_fmt" },
    hcl = { "hcl" },
    nix = { "nixfmt" },
    proto = { "buf" },

    -- Other languages
    dart = { "dart_format" },
    elixir = { "mix" },
    erlang = { "erlfmt" },
    ocaml = { "ocamlformat" },
    haskell = { "ormolu" },
    clojure = { "cljfmt" },
    julia = { "runic" },
    r = { "air" },
    perl = { "perltidy" },
    gleam = { "gleam" },
    zig = { "zigfmt" },
    typst = { "typstyle" },
    tex = { "latexindent" },
    bib = { "bibtex-tidy" },

    -- Documentation
    rst = { "rstfmt" },
    org = { "orgfmt" },

    -- Git
    gitcommit = { "gitlint" },
    gitrebase = { "gitlint" },

    -- General cleanup for otherwise unsupported filetypes
    ["_"] = { "trim_whitespace", "trim_newlines" },
  },

  -- -- Format on save
  -- format_on_save = {
  --   timeout_ms = 1000,
  --   lsp_format = "fallback",
  -- },

  -- Format on command
  format_after_save = nil,

  -- Notifications
  notify_on_error = true,
  notify_no_formatters = true,
}

return options
