return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {
			lua = { "stylua", "trailing_blank_line" },
			python = { "isort", "black", "trailing_blank_line" },
			rust = { "rustfmt", "trailing_blank_line", lsp_format = "fallback" },
			javascript = { "prettierd", "prettier", "trailing_blank_line", stop_after_first = true },
			typescript = { "prettierd", "prettier", "trailing_blank_line", stop_after_first = true },
			json = { "prettier", "trailing_blank_line" },
			markdown = { "prettier", "trailing_blank_line" },
			sh = { "shfmt", "trailing_blank_line" },
			yaml = { "prettier", "trailing_blank_line" },
		},

		formatters = {
			trailing_blank_line = {
				format = function(_, _, ctx, callback)
					local bufnr = (type(ctx.buf) == "number" and ctx.buf) or vim.api.nvim_get_current_buf()
					local line_count = vim.api.nvim_buf_line_count(bufnr)
					if line_count == 0 then
						callback(nil, nil)
						return
					end

					local lines = vim.api.nvim_buf_get_lines(bufnr, 0, line_count, true)
					local last_line = lines[#lines]
					if last_line ~= "" then
						table.insert(lines, "")
						callback(nil, lines)
						return
					end

					callback(nil, nil)
				end,
			},
		},

		-- set default options
		default_format_opts = {
			lsp_format = "fallback",
		},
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
