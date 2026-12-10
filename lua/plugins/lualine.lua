--[[
		lualine.nvim = a better replacement for the default status bar from the bottom
--]]

return {
	"nvim-lualine/lualine.nvim",
   dependencies = { "nvim-tree/nvim-web-devicons", "folke/noice.nvim" },

	opts = {
		theme = "ayu_dark",
		options = {
			disabled_filetypes = {
				statusline =	{ "snacks_dashboard", "dashboard", }, -- remainder that this doesnt work
				winbar =		{ "snacks_dashboard", "dashboard", },
			},
		},
	},
}
