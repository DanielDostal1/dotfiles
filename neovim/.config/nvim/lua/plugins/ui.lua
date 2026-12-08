return {
	{
		"folke/tokyonight.nvim",
		name = "tokyonight",
		lazy = false,
		priority = 1000,
		config = function()
			require("tokyonight").setup({
				transparent = true,
			})

			vim.cmd.colorscheme("tokyonight")
		end,
	},
	{
		"rose-pine/neovim",
		name = "rose-pine",
		-- config = function()
		-- 	vim.cmd("colorscheme rose-pine")
		-- end,
	},
	{
		"rebelot/kanagawa.nvim",
		name = "kanagawa",
		lazy = false,
		priority = 1000,
		-- config = function()
		-- 	require("kanagawa").setup({
		-- 		-- transparent = true
		-- 	})
		-- 	vim.cmd.colorscheme("kanagawa")
		-- end,
	},
	{
		"scottmckendry/cyberdream.nvim",
		lazy = false,
		priority = 1000,
	},
	{
		"everviolet/nvim",
		name = "evergarden",
		priority = 1000,
		opts = {
			theme = {
				variant = "fall", -- 'winter'|'fall'|'spring'|'summer'
				accent = "green",
			},
			editor = {
				transparent_background = true,
				-- sign = { color = "none" },
				-- float = {
				-- 	color = "mantle",
				-- 	solid_border = false,
				-- },
				-- completion = {
				-- 	color = "surface0",
				-- },
			},
		},
	},
	{
		"MunifTanjim/nui.nvim",
	},
	{
		-- Highlight todo, notes, etc in comments
		"folke/todo-comments.nvim",
		event = "VimEnter",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = { signs = false },
	},
	{
		"norcalli/nvim-colorizer.lua",
		config = function()
			require("colorizer").setup({
				"*",
			}, {
				css = true,
			})
		end,
	},
}
