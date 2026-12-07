--[[
		render-markdown.nvim: show proper tittles, bulletdot lists and stuff for markdown files (.md)
--]]

return {
	"MeanderingProgrammer/render-markdown.nvim",

	dependencies = { "nvim-treesitter/nvim-treesitter" },
	ft = { "markdown" },

	opts = {
		bullet = {
			icons = {
				"●",
				"○",
				"◆",
				"◇"
			},
		}, -- one per nesting level
	},
}
