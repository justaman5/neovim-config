local obsidian_configs = require("config.obsidian")
local M = {}


M.workspaces = function()
	local workspaces = {}

	for name, _ in vim.fs.dir(obsidian_configs.VAULTS_PATH) do
		table.insert(workspaces, {
			name = name,
			path = obsidian_configs.VAULTS_PATH .. "/" .. name
		})
	end

	return workspaces
end

return M
