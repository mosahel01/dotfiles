vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "-", vim.cmd.Oil)
vim.keymap.set("n", "<Esc>", vim.cmd.nohlsearch)

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "<leader>xx", "<cmd>!chmod +x %<CR>", { silent = true })

-- tab bar (breadcrumbs)
vim.keymap.set("n", "<leader>bh", function()
    if vim.o.showtabline == 0 then
        vim.o.showtabline = 2
        vim.notify("Tab bar shown", vim.log.levels.INFO)
    else
        vim.o.showtabline = 0
        vim.notify("Tab bar hidden", vim.log.levels.INFO)
    end
end, { desc = "Toggle tab bar visibility" })

-- lazygit
vim.keymap.set("n", "<leader>lg", function()
  if vim.fn.executable("lazygit") == 0 then
    vim.notify("lazygit not found in PATH", vim.log.levels.ERROR)
    return
  end

  local width = math.floor(vim.o.columns * 0.9)
  local height = math.floor(vim.o.lines * 0.9)
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  local buf = vim.api.nvim_create_buf(false, true)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
  })

  vim.fn.termopen("lazygit", {
    on_exit = function()
      if vim.api.nvim_win_is_valid(win) then
        vim.api.nvim_win_close(win, true)
      end
      if vim.api.nvim_buf_is_valid(buf) then
        vim.api.nvim_buf_delete(buf, { force = true })
      end
    end,
  })

  vim.cmd("startinsert")
end, { desc = "Open lazygit in floating window" })
