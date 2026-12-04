return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "isort", "black" },
			rust = { "rustfmt", lsp_format = "fallback" },
			javascript = { "prettierd", "prettier", stop_after_first = true },
			typescript = { "prettierd", "prettier", stop_after_first = true },
			json = { "prettier" },
			markdown = { "prettier" },
			sh = { "shfmt" },
			yaml = { "prettier" },
		},

		-- set default options
		default_format_opts = {
			lsp_format = "fallback",
		}
	},
	keys = {
		{
			"<leader>lf",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			 mode = { "n", "v" },
			desc = "Format buffer or selection",
		},
	},
}
