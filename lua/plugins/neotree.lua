return {}

--[[
return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-tree/nvim-web-devicons",
    },
    lazy = false, -- neo-tree will lazily load itself

	opts = {
		filesystem = {
			filtered_items = {
				visible = true,       -- Treats hidden items as just dimmed, not hidden
				hide_dotfiles = false,-- Shows files starting with a dot (e.g., .gitignore)
				hide_hidden = false,  -- Windows-only: shows files with the "hidden" attribute
				follow_current_file = { enabled = true } 
			},
		},
		window = {
			position = "right",
			width = 30,
			mappings = { ["<cr>"] = "open_split" }
		},
		close_if_last_window = true,
	},
}
--]]
