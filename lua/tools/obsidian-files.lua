-- =========| EXTERNAL |===============================================

local obsidian_configs = require("config.obsidian")

-- =========| MODULE |===============================================

local M = {}

M.vaults = function()
	local workspaces = {}

	for name, _ in vim.fs.dir(obsidian_configs.VAULTS_PATH) do
		table.insert(workspaces, {
			name = name,
			path = obsidian_configs.VAULTS_PATH .. "/" .. name
		})
	end

	return workspaces
end

M.snacks_section = function()
	local vaults_path = obsidian_configs.VAULTS_PATH
	local items = {}

	for name, type in vim.fs.dir(vaults_path) do
		if type == "directory" and not string.match(name, "^%.") then
			local full_path = vaults_path .. "/" .. name

			table.insert(items, {
				icon = "󰠮 ",
				autokey = true,
				desc = name,
				action = function()
					vim.cmd.cd(full_path)
					Snacks.dashboard.pick("files", { cwd = full_path, hidden = false,})
				end,
			})
		end
	end

	return {
		pane = 2,
		icon = " ",
		title = "Obsidian Vaults",
		indent = 2,
		padding = 1,
		items,
	}
end

return M
