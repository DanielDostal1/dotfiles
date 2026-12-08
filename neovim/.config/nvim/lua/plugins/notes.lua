return {
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		opts = {
			ignore = function(buf)
				return vim.bo[buf].buftype == "nofile"
			end,
		},
	},
}
