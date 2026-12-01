--[[
		noice.nvim = helpful utility that replaces default popup menus, command line and messages UI
		with a better interface
--]]

return {
	"folke/noice.nvim",
	event = "VeryLazy",
	opts = {
    -- add any options here
	},
	dependencies = {
		-- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
		"MunifTanjim/nui.nvim",
		-- OPTIONAL:
		--   `nvim-notify` is only needed, if you want to use the notification view.
		--   If not available, we use `mini` as the fallback
		"rcarriga/nvim-notify",
   },

	config = function(_, opts)
		require("noice").setup(opts)
		-- main command bar background
		vim.api.nvim_set_hl(0, "NoiceCmdlinePopup", { bg = "#1e1e2e" })

		-- Optional: Match the border and icon backgrounds so there are no transparent gaps
		vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorder", { fg = "#89b4fa", bg = "#1e1e2e" })
		vim.api.nvim_set_hl(0, "NoiceCmdlineIcon", { fg = "#89b4fa", bg = "#1e1e2e" })
	end,
}
