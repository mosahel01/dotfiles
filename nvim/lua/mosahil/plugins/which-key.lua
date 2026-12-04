return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  dependencies = {
    "nvim-tree/nvim-web-devicons", -- Optional: auto-detects icons for plugins & keymaps
  },
  opts = {
    preset = "modern", -- "classic" | "modern" | "helix"

    -- Show the popup quickly (in ms) independently of vim.o.timeoutlen
    delay = function(ctx)
      return ctx.plugin and 0 or 150
    end,

    -- Automatically detect triggers across all modes (normal, insert, visual, operator, etc.)
    triggers = {
      { "<auto>", mode = "nixsotc" },
    },

    -- Group labels for prefixes used across your plugins
    spec = {
      { "<leader>b", group = "Buffers" },
      { "<leader>c", group = "Code / LSP" },
      { "<leader>f", group = "Find / Files" },
      { "<leader>g", group = "Git" },
      { "<leader>s", group = "Search" },
      { "g", group = "Goto" },
      { "[", group = "Previous" },
      { "]", group = "Next" },
    },

    plugins = {
      marks = true,     -- shows a list of your marks on ' and `
      registers = true, -- shows your registers on " in NORMAL or <C-r> in INSERT
      spelling = {
        enabled = true,
        suggestions = 20,
      },
      presets = {
        operators = true,    -- adds help for operators like d, y, c
        motions = true,      -- adds help for motions
        text_objects = true, -- help for text objects triggered after entering an operator
        windows = true,      -- default bindings on <c-w>
        nav = true,          -- misc bindings to work with windows
        z = true,            -- bindings for folds, spelling and others prefixed with z
        g = true,            -- bindings for prefixed with g
      },
    },

    win = {
      border = "rounded",
      padding = { 1, 2 },
    },

    icons = {
      mappings = true, -- auto-detect icons from lazy.nvim plugins
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Local Keymaps (which-key)",
    },
    {
      "<leader>wk",
      function()
        require("which-key").show({ global = true })
      end,
      desc = "All Global Keymaps (which-key)",
    },
  },
}
