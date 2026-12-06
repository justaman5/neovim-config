--------------------------------// EXTERNAL \\-----------------------------

local obsidian_files_utils = require("tools.obsidian-files")

-------------------------------// PLUGIN \\-------------------------------

return {
	"obsidian-nvim/obsidian.nvim",

	version = "*",
	ft = "markdown",

	opts = {
		workspaces = obsidian_files_utils.workspaces(),
		legacy_commands = false,
	},
}
