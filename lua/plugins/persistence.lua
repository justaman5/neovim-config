--[[
		persistence.nvim = saves the active session under ~/.local/state/nvim/sessions on exit
		different per directory, so when opening from a directory or from home, it will restore the session from there 

		WARN: it will save all directories no matter what, use olimorris/persisted.nvim to only save for certain dirs, like only for git projects
--]]

return {
	"folke/persistence.nvim",
	event = "BufReadPre", -- this will only start session saving when an actual file was opened

	-- stylua: ignore
    keys = {
		{ "<leader>ss", function() require("persistence").select() end,desc = "Select Session" },
		{ "<leader>sr", function() require("persistence").load({ last = true }) end, desc = "Restore Last Session" },
		{ "<leader>sd", function() require("persistence").stop() end, desc = "Don't Save Current Session" },
    },

	opts = {
		-- add any custom options here
	}
}
