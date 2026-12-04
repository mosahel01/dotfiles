return {
	"ThunderBoltCODMYT/gruber-darker.vim",
	lazy = false,
	priority = 1000,
	config = function()
		vim.cmd("colorscheme gruber-darker")

		local hl_groups = vim.api.nvim_get_hl(0, {})
		for name, hl in pairs(hl_groups) do
			if hl.italic then
				hl.italic = false
				vim.api.nvim_set_hl(0, name, hl)
			end
		end
	end,
}


-- 	{
--   "blazkowolf/gruber-darker.nvim",
--   lazy = false,
--   priority = 1000,
--   opts = {
--     bold = true,
--     invert = {
--       signs = false,
--       tabline = false,
--       visual = false,
--     },
--     italic = {
--       strings = false,
--       comments = false,
--       operators = false,
--       folds = false,
--     },
--     undercurl = true,
--     underline = true,
--   },
--   config = function(_, opts)
--     require("gruber-darker").setup(opts)
--     vim.cmd.colorscheme("gruber-darker")
--   end,
-- }
