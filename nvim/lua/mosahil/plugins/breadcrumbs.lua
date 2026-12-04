return {
	"romgrk/barbar.nvim",
	dependencies = {
		"lewis6991/gitsigns.nvim", 
		"nvim-tree/nvim-web-devicons", 
	},
	init = function()
		vim.g.barbar_auto_setup = false
	end,
	opts = {
		animation = false,
		auto_hide = true,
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
	keys = {
		-- { "<A-,>",     "<Cmd>BufferPrevious<CR>",            desc = "Previous buffer" },
		-- { "<A-.>",     "<Cmd>BufferNext<CR>",                desc = "Next buffer" },

		{ "<S-h>",     "<Cmd>BufferPrevious<CR>",            desc = "Previous buffer" },
		{ "<S-l>",     "<Cmd>BufferNext<CR>",                desc = "Next buffer" },

		{ "<C-S-h>",     "<Cmd>BufferMovePrevious<CR>",        desc = "Move buffer left" },
		{ "<C-S-l>",     "<Cmd>BufferMoveNext<CR>",            desc = "Move buffer right" },

		-- { "<A-1>",     "<Cmd>BufferGoto 1<CR>",              desc = "Goto buffer 1" },
		-- { "<A-2>",     "<Cmd>BufferGoto 2<CR>",              desc = "Goto buffer 2" },
		-- { "<A-3>",     "<Cmd>BufferGoto 3<CR>",              desc = "Goto buffer 3" },
		-- { "<A-4>",     "<Cmd>BufferGoto 4<CR>",              desc = "Goto buffer 4" },
		-- { "<A-5>",     "<Cmd>BufferGoto 5<CR>",              desc = "Goto buffer 5" },
		-- { "<A-6>",     "<Cmd>BufferGoto 6<CR>",              desc = "Goto buffer 6" },
		-- { "<A-7>",     "<Cmd>BufferGoto 7<CR>",              desc = "Goto buffer 7" },
		-- { "<A-8>",     "<Cmd>BufferGoto 8<CR>",              desc = "Goto buffer 8" },
		-- { "<A-9>",     "<Cmd>BufferGoto 9<CR>",              desc = "Goto buffer 9" },
		-- { "<A-0>",     "<Cmd>BufferLast<CR>",                desc = "Goto last buffer" },

		{ "<C-S-p>",     "<Cmd>BufferPin<CR>",                 desc = "Pin/unpin buffer" },
		-- { "<A-c>",     "<Cmd>BufferClose<CR>",               desc = "Close buffer" },
		-- { "<C-p>",     "<Cmd>BufferPick<CR>",                desc = "Pick buffer" },

		{ "<Space>bb", "<Cmd>BufferOrderByBufferNumber<CR>", desc = "Sort buffers by number" },
		{ "<Space>bn", "<Cmd>BufferOrderByName<CR>",         desc = "Sort buffers by name" },
		{ "<Space>bd", "<Cmd>BufferOrderByDirectory<CR>",    desc = "Sort buffers by directory" },
		{ "<Space>bl", "<Cmd>BufferOrderByLanguage<CR>",     desc = "Sort buffers by language" },
		{ "<Space>bw", "<Cmd>BufferOrderByWindowNumber<CR>", desc = "Sort buffers by window number" },
	},
	version = "^1.0.0", -- pin to v1.x for stability
}
