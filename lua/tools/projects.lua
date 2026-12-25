-- ==========| EXTERNAL |===============================================

local configs = require("config.projects")
local persistence = require("persistence")

-- ==========| MODULE |=================================================

local M = {}

---grabs the projects on the projects directory and makes them entries that Snacks.picker understands
---@return table
M.projects = function()
	local iter = vim.fs.dir(configs.PROJECTS_DIR)
	local projects = {}

	for name, type in iter do
		if type ~= "directory" then goto continue end
		local path = vim.fs.joinpath(configs.PROJECTS_DIR, name)


		projects[#projects+1] = {
			text = name,
			action = function()
				vim.fn.chdir(path) -- changes the cwd jump to the project
				M.open_project() -- restore its session
			end,
		}
		::continue::
	end

	return projects
end

---open a project and load its session stored with if one exists, otherwise
---just point to the cwd and open a draft unnamed buffer
function M.open_project()
	if not persistence.active() then
		persistence.start() -- make sure persistence is open
	end

	local session = persistence.current()

	if vim.fn.filereadable(session) == 1 then
		-- session exists, so load it from persistence 
		persistence.load()
	else
		-- creates a new unamed empty buffer in the current window split if its the first time
		vim.cmd("enew")
	end
end

---projects entry for the snacks dashboard
M.projects_picker = function()
	Snacks.picker({
		title = "Projects",
		layout = { preset = "select", preview = "main" },
		items = M.projects(),
		format = function(item, _)
			return { { item.text } }
		end,
		confirm = function(picker, item)
			picker:close()
			item.action()
		end,
	})
end

return M
