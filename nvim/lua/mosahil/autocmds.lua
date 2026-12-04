-- autocommands goes here

-- yank on highlight
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight text briefly on yank",
  group = vim.api.nvim_create_augroup("HighlightYank", { clear = true }),
  callback = function()
    (vim.hl or vim.highlight).on_yank({
      higroup = "IncSearch", -- Highlight group (e.g., "Visual", "Search", "IncSearch")
      timeout = 200,         -- Duration in milliseconds
    })
  end,
})

