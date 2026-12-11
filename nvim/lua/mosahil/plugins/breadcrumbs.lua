return {
	"romgrk/barbar.nvim",
	dependencies = {
		"lewis6991/gitsigns.nvim",
		"nvim-tree/nvim-web-devicons",
	},
	init = function()
		vim.g.barbar_auto_setup = false
		vim.opt.showtabline = 0
	end,
	opts = {
		animation = false,
		auto_hide = false, -- handled manually via showtabline so multiple open buffers stay hidden
		tabpages = true,
		clickable = true,
		icons = {
			buffer_index = false,
			buffer_number = false,
			button = "",
			diagnostics = {
				[vim.diagnostic.severity.ERROR] = { enabled = true, icon = "ﬀ" },
				[vim.diagnostic.severity.WARN] = { enabled = false },
				[vim.diagnostic.severity.INFO] = { enabled = false },
				[vim.diagnostic.severity.HINT] = { enabled = true },
			},
			gitsigns = {
				added = { enabled = true, icon = "+" },
				changed = { enabled = true, icon = "~" },
				deleted = { enabled = true, icon = "-" },
			},
			filetype = {
				custom_colors = false,
				enabled = true,
			},
			separator = { left = "▎", right = "" },
			modified = { button = "●" },
			pinned = { button = "", filename = true },
		},
		maximum_padding = 1,
		minimum_padding = 1,
		maximum_length = 30,
	},
	config = function(_, opts)
		require("barbar").setup(opts)

		local group = vim.api.nvim_create_augroup("BarbarSelectiveTabline", { clear = true })
		local hide_timer = vim.uv.new_timer()

		local function has_pinned_buffers()
			local state = require("barbar.state")
			for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
				if vim.api.nvim_buf_is_valid(bufnr) and vim.bo[bufnr].buflisted then
					local buf_data = state.get_buffer_data and state.get_buffer_data(bufnr)
					if buf_data and buf_data.pinned then
						return true
					end
				end
			end
			return false
		end

		local function sync_tabline()
			if has_pinned_buffers() then
				if hide_timer then
					hide_timer:stop()
				end
				vim.opt.showtabline = 2
			else
				vim.opt.showtabline = 0
			end
		end

		local function flash_tabline(delay_ms)
			vim.opt.showtabline = 2
			if hide_timer then
				hide_timer:stop()
				hide_timer:start(delay_ms or 1200, 0, vim.schedule_wrap(function()
					sync_tabline()
				end))
			end
		end

		vim.api.nvim_create_autocmd("User", {
			group = group,
			pattern = {
				"BarbarBufferPin",
				"BarbarBufferMoved",
				"BarbarBufferUpdate",
			},
			callback = function(ev)
				if ev.match == "BarbarBufferMoved" then
					flash_tabline(1200)
				else
					sync_tabline()
				end
			end,
		})

		vim.api.nvim_create_autocmd("BufEnter", {
			group = group,
			callback = function()
				if not has_pinned_buffers() and (not hide_timer or not hide_timer:is_active()) then
					vim.opt.showtabline = 0
				end
			end,
		})
	end,
	keys = {
		{
			"<S-h>",
			function()
				vim.opt.showtabline = 2
				vim.cmd("BufferPrevious")
			end,
			desc = "Previous buffer",
		},
		{
			"<S-l>",
			function()
				vim.opt.showtabline = 2
				vim.cmd("BufferNext")
			end,
			desc = "Next buffer",
		},
		{
			"<C-S-h>",
			function()
				vim.opt.showtabline = 2
				vim.cmd("BufferMovePrevious")
			end,
			desc = "Move buffer left",
		},
		{
			"<C-S-l>",
			function()
				vim.opt.showtabline = 2
				vim.cmd("BufferMoveNext")
			end,
			desc = "Move buffer right",
		},
		{ "<C-S-p>", "<Cmd>BufferPin<CR>", desc = "Pin/unpin buffer" },
		{ "<Space>bb", "<Cmd>BufferOrderByBufferNumber<CR>", desc = "Sort buffers by number" },
		{ "<Space>bn", "<Cmd>BufferOrderByName<CR>",         desc = "Sort buffers by name" },
		{ "<Space>bd", "<Cmd>BufferOrderByDirectory<CR>",    desc = "Sort buffers by directory" },
		{ "<Space>bl", "<Cmd>BufferOrderByLanguage<CR>",     desc = "Sort buffers by language" },
		{ "<Space>bw", "<Cmd>BufferOrderByWindowNumber<CR>", desc = "Sort buffers by window number" },
		{ "<Space>bx", "<Cmd>BufferClose<CR>",               desc = "Close buffer" },
	},
	version = "^1.0.0",
}
