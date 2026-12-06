--[[
		which-key.nvim = shows commands options and descriptions when possible when doing something,
		for exemple, showing available commands when pressing the leader key
--]]

return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {},
	keys = { 
		{ 
			"<leader>?", 
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer Local Keymaps (which-key)",
		},
	},
}
