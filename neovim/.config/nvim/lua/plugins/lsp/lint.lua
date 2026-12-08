return {
	{
		"mfussenegger/nvim-lint",
		config = function()
			local linters_with_ft = require("plugins.lsp.packages").linters_with_ft
			local utils = require("core.utils")

			local lint = require("lint")
			lint.linters_by_ft = utils.packages_by_ft_with_commands(linters_with_ft)

			local lint_augroup = vim.api.nvim_create_augroup("nvim-lint", { clear = true })
			vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
				group = lint_augroup,
				callback = function()
					lint.try_lint(nil, {
						filter = function(linter)
							local cmd = type(linter.cmd) == "function" and linter.cmd() or linter.cmd
							return vim.fn.executable(cmd) == 1
						end,
					})
				end,
			})
		end,
	},
}
