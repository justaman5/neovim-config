--[[
		lualine.nvim = a better replacement for the default status bar from the bottom
--]]

return {
	"nvim-lualine/lualine.nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
		"folke/noice.nvim",
		"folke/trouble.nvim",
	},

	opts = {
		theme = "ayu_dark",
		options = {
			disabled_filetypes = {
				statusline =	{ "snacks_dashboard", "dashboard", }, -- remainder that this doesnt work
				winbar =		{ "snacks_dashboard", "dashboard", },
			},
		},
		sections = {
			lualine_c = { }, -- {"filename"}
		},
	},

	config = function(_, opts)
		local trouble = require("trouble")
		local symbols = trouble.statusline({
			mode = "lsp_document_symbols",
			groups = {},
			title = false,
			filter = { range = true },
			format = "{kind_icon}{symbol.name:Normal}",
			-- The following line is needed to fix the background color
			-- Set it to the lualine section you want to use
			hl_group = "lualine_c_normal",
		})
		table.insert(opts.sections.lualine_c, {
			symbols.get,
			cond = symbols.has,
		})

		require("lualine").setup(opts)
	end,
}
