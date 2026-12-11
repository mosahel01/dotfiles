return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			-- Mason & LSP integration
			{
				"williamboman/mason.nvim",
				opts = {
					ui = {
						border = "rounded",
						keymaps = {
							apply_language_filter = "<C-f>",
						},
					},
				},
			},
			"williamboman/mason-lspconfig.nvim",
			"hrsh7th/cmp-nvim-lsp",

			-- Better code action UI with diff preview
			"aznhe21/actions-preview.nvim",

			-- Autocompletion & Snippets
			"hrsh7th/nvim-cmp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			{
				"L3MON4D3/LuaSnip",
				version = "v2.*",
				build = "make install_jsregexp",
				dependencies = { "rafamadriz/friendly-snippets" },
			},
			"saadparwaiz1/cmp_luasnip",
		},
		config = function()
			local cmp = require("cmp")
			local luasnip = require("luasnip")
			local cmp_nvim_lsp = require("cmp_nvim_lsp")
			local actions_preview = require("actions-preview")

			-- Ensure mason is initialized with its UI options
			require("mason").setup({
				ui = {
					border = "rounded",
					keymaps = {
						apply_language_filter = "<C-f>",
					},
				},
			})

			-- Better code actions popup with live diff preview
			actions_preview.setup({
				highlight_command = {
					require("actions-preview.highlight").diff_highlight(),
				},
			})

			-- Load VSCode-style snippets from friendly-snippets
			require("luasnip.loaders.from_vscode").lazy_load()

			-- Helper for Super-Tab check
			local has_words_before = function()
				unpack = unpack or table.unpack
				local line, col = unpack(vim.api.nvim_win_get_cursor(0))
				return col ~= 0
					and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match("%s") == nil
			end

			-- Helper: request "source.addMissingImports" when supported, otherwise fall back to code actions
			local function add_missing_imports()
				local bufnr = vim.api.nvim_get_current_buf()
				local clients = vim.lsp.get_clients({ bufnr = bufnr })
				local supports_source_import = false

				for _, client in ipairs(clients) do
					if client:supports_method("textDocument/codeAction") then
						supports_source_import = true
						break
					end
				end

				if not supports_source_import then
					vim.notify("No active LSP with code action support in this buffer", vim.log.levels.WARN)
					return
				end

				vim.lsp.buf.code_action({
					context = {
						only = { "source.addMissingImports" },
						diagnostics = vim.diagnostic.get(bufnr),
					},
					apply = true,
				})
			end

			-- nvim-cmp setup with Super-Tab + Enter confirm + Snippet jumping
			cmp.setup({
				snippet = {
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
				window = {
					completion = cmp.config.window.bordered(),
					documentation = cmp.config.window.bordered(),
				},
				mapping = cmp.mapping.preset.insert({
					["<C-b>"] = cmp.mapping.scroll_docs(-4),
					["<C-f>"] = cmp.mapping.scroll_docs(4),
					["<C-Space>"] = cmp.mapping.complete(),
					["<C-e>"] = cmp.mapping.abort(),
					["<CR>"] = cmp.mapping.confirm({ select = true }),

					-- Super-Tab
					["<Tab>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_next_item()
						elseif luasnip.expand_or_locally_jumpable() then
							luasnip.expand_or_jump()
						elseif has_words_before() then
							cmp.complete()
						else
							fallback()
						end
					end, { "i", "s" }),
					["<S-Tab>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_prev_item()
						elseif luasnip.locally_jumpable(-1) then
							luasnip.jump(-1)
						else
							fallback()
						end
					end, { "i", "s" }),
				}),
				sources = cmp.config.sources({
					{ name = "nvim_lsp" },
					{ name = "luasnip" },
					{ name = "path" },
				}, {
					{ name = "buffer" },
				}),
			})

			-- Broadcast nvim-cmp capabilities to all LSP servers
			local capabilities = cmp_nvim_lsp.default_capabilities()

			-- Standard LSP keymaps on attach
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
				callback = function(ev)
					local opts = { buffer = ev.buf, silent = true }
					vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
					vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
					vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
					vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
					vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

					-- Upgraded code action menu with diff preview
					vim.keymap.set({ "n", "v" }, "<leader>ca", actions_preview.code_actions, opts)

					-- Quick auto-import / organize imports actions
					vim.keymap.set("n", "<leader>ai", add_missing_imports, opts)
					vim.keymap.set("n", "<leader>oi", function()
						vim.lsp.buf.code_action({
							context = {
								only = { "source.organizeImports" },
								diagnostics = vim.diagnostic.get(ev.buf),
							},
							apply = true,
						})
					end, opts)

					vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
				end,
			})

			-- Mason-LSPConfig server list & automatic setup
			require("mason-lspconfig").setup({
				ensure_installed = {
					"ts_ls", -- TypeScript / JavaScript
					"pyright", -- Python
					"bashls", -- Bash
					"lua_ls", -- Lua
					"taplo", -- TOML
					"gopls", -- Go
					"jdtls", -- Java
					"marksman", -- Markdown

					-- -- invalid entries
					-- "prettier",
					-- "prettierd",
				},
				handlers = {
					-- Default handler for all other servers (e.g., taplo, marksman)
					function(server_name)
						require("lspconfig")[server_name].setup({
							capabilities = capabilities,
						})
					end,

					-- Detailed JS / TS settings (`ts_ls`)
					["ts_ls"] = function()
						require("lspconfig").ts_ls.setup({
							capabilities = capabilities,
							settings = {
								completions = {
									completeFunctionCalls = true,
								},
								typescript = {
									preferences = {
										importModuleSpecifier = "shortest",
										includeCompletionsForModuleExports = true,
										includeCompletionsForImportStatements = true,
									},
									updateImportsOnFileMove = {
										enabled = "always",
									},
									inlayHints = {
										includeInlayParameterNameHints = "literals",
										includeInlayParameterNameHintsWhenArgumentMatchesName = false,
										includeInlayFunctionParameterTypeHints = true,
										includeInlayVariableTypeHints = false,
										includeInlayPropertyDeclarationTypeHints = true,
										includeInlayFunctionLikeReturnTypeHints = true,
										includeInlayEnumMemberValueHints = true,
									},
								},
								javascript = {
									preferences = {
										importModuleSpecifier = "shortest",
										includeCompletionsForModuleExports = true,
										includeCompletionsForImportStatements = true,
									},
									updateImportsOnFileMove = {
										enabled = "always",
									},
									inlayHints = {
										includeInlayParameterNameHints = "literals",
										includeInlayFunctionParameterTypeHints = true,
										includeInlayPropertyDeclarationTypeHints = true,
										includeInlayFunctionLikeReturnTypeHints = true,
									},
								},
							},
						})
					end,

					-- Python settings (`pyright`)
					["pyright"] = function()
						require("lspconfig").pyright.setup({
							capabilities = capabilities,
							settings = {
								python = {
									analysis = {
										typeCheckingMode = "basic",
										autoSearchPaths = true,
										useLibraryCodeForTypes = true,
										autoImportCompletions = true,
										diagnosticMode = "workspace",
									},
								},
							},
						})
					end,

					-- Lua settings (`lua_ls`)
					["lua_ls"] = function()
						require("lspconfig").lua_ls.setup({
							capabilities = capabilities,
							settings = {
								Lua = {
									runtime = {
										version = "LuaJIT",
									},
									diagnostics = {
										globals = { "vim" },
									},
									workspace = {
										checkThirdParty = false,
										library = vim.api.nvim_get_runtime_file("", true),
									},
									hint = {
										enable = true,
									},
									telemetry = {
										enable = false,
									},
								},
							},
						})
					end,

					-- Bash settings (`bashls`)
					["bashls"] = function()
						require("lspconfig").bashls.setup({
							capabilities = capabilities,
							settings = {
								bashIde = {
									globPattern = "*@(.sh|.inc|.bash|.command)",
								},
							},
						})
					end,

					-- Go settings (`gopls`)
					["gopls"] = function()
						require("lspconfig").gopls.setup({
							capabilities = capabilities,
							settings = {
								gopls = {
									usePlaceholders = true,
									staticcheck = true,
									analyses = {
										unusedparams = true,
									},
								},
							},
						})
					end,

					-- Java (`jdtls`)
					["jdtls"] = function()
						require("lspconfig").jdtls.setup({
							capabilities = capabilities,
						})
					end,
				},
			})
		end,
	},
}
