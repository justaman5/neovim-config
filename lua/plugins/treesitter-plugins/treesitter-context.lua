--[[
		treesitter-context: shows on the top the current context scope that the mouse is on, like the array, function, scope and general
--]]

return {
	"nvim-treesitter/nvim-treesitter-context",

	dependencies = { "nvim-treesitter/nvim-treesitter" },

	opts = {
		enable = true,
		max_lines = 2,
	},
}
