--[[
		noice.nvim = helpful utility that replaces default popup menus, command line and messages UI
		with a better interface
--]]

return {
	"folke/noice.nvim",
	
	event = "VeryLazy",
	dependencies = {
		-- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
		"MunifTanjim/nui.nvim",
		-- OPTIONAL:
		--   `nvim-notify` is only needed, if you want to use the notification view.
		--   If not available, we use `mini` as the fallback
		"rcarriga/nvim-notify",
   },

	opts = {},
}
