--------------------------------// EXTERNAL \\-----------------------------

local ObsidianFilesUtils = require("tools.obsidian-files")

-------------------------------// PLUGIN \\-------------------------------

return {
	"epwalsh/obsidian.nvim",

	version = "*",  -- recommended, use latest release instead of latest commit
	lazy = true,
	ft = "markdown",
	dependencies = {"nvim-lua/plenary.nvim",},

	opts = {
		workspaces = ObsidianFilesUtils.workspaces(),
	},
}
