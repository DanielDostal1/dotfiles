return {
	{
		"pmizio/typescript-tools.nvim",
		dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
		opts = {
			settings = {
				publish_diagnostic_on = "change",
				expose_as_code_action = {
					"add_missing_imports",
					"remove_unused_imports",
					"organize_imports",
				},
				tsserver_plugins = {},
			},
		},
	},
	{
		"GustavEikaas/easy-dotnet.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope.nvim",
			"mfussenegger/nvim-dap",
		},
		config = function()
			require("easy-dotnet").setup({
				lsp = { enabled = false },
				auto_bootstrap_namespace = {
					type = "file_scoped",
					enabled = true,
					use_clipboard_json = {
						behavior = "prompt", --'auto' | 'prompt' | 'never',
						register = "+", -- which register to check
					},
				},
			})
		end,
	},
	{
		"seblyng/roslyn.nvim",
		ft = { "cs", "razor" },
		init = function()
			vim.lsp.config("roslyn", {
				capabilities = require("cmp_nvim_lsp").default_capabilities(),
				settings = {
					["csharp|completion"] = {
						dotnet_show_completion_items_from_unimported_namespaces = true,
						dotnet_show_name_completion_suggestions = true,
					},
					["csharp|code_lens"] = {
						dotnet_enable_references_code_lens = false,
						dotnet_enable_tests_code_lens = false,
					},
				},
			})
		end,
		opts = {
			broad_search = true,
		},
	},
}
