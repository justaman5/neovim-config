--[[
		bufferline.lua = shows a topbar for all active open files/buffers 
--]]

-- ========| EXTERNAL |======================================================

local colorscheme_utils = require("tools.colorscheme")
local icons_module = require("config.icons")

-- ========| HELPER FUNCTIONS |=============================================

local function diagnostics_indicators(_, _, diagnostics_dict, _)
	local icons = {
		error = icons_module.code_error,
		warning = icons_module.code_warn,
		hint = icons_module.code_hint
	}
	local parts = {}
	if diagnostics_dict.error then
		table.insert(parts, icons.error .. diagnostics_dict.error)
	end
	if diagnostics_dict.warning then
		table.insert(parts, icons.warning .. diagnostics_dict.warning)
	end
	if diagnostics_dict.hint then
		table.insert(parts, icons.hint .. diagnostics_dict.hint)
	end
	return table.concat(parts, " ")
end

-- ========| PLUGIN |=======================================================  

return {
	"akinsho/bufferline.nvim",

	version = "*",
	dependencies = 'nvim-tree/nvim-web-devicons',

	opts = function()
		local base     = colorscheme_utils.hl_hex("Normal", "bg")             or	"#1e1e2e" -- bar background
		local inactive = colorscheme_utils.hl_hex("CursorLine", "bg")         or	"#2a2a3a" -- inactive tabs
		local dim      = colorscheme_utils.hl_hex("Comment", "fg")            or	"#888888" -- inactive text
		local accent   = colorscheme_utils.hl_hex("Keyword", "fg")            or	"#ff6b9d" -- active tab color
		local err_fg   = colorscheme_utils.hl_hex("DiagnosticError", "fg")    or	"#f38ba8" -- error icon color
		local warn_fg  = colorscheme_utils.hl_hex("DiagnosticWarn", "fg")     or	"#f9e2af" -- warning icon color

		return {
			options = {
				indicator = { style = 'none' }, -- the accent color already marks the active tab
				always_show_bufferline = true,
				separator_style = "slant", -- slant for triangular, slope for tilted borders, 
				diagnostics = "nvim_lsp",
				diagnostics_indicator = diagnostics_indicators,

				offsets = {
					{ filetype = "snacks_layout_box", text = "Explorer", separator = true },
					{ filetype = "trouble", text = "Sidebar", separator = true },
				},
			},

			highlights = {
				fill = { bg = base },

				----------------- inactive tabs
				background     = { bg = inactive, fg = dim },
				buffer_visible = { bg = inactive, fg = dim },
				close_button   = { bg = inactive, fg = dim },
				modified       = { bg = inactive, fg = accent },

				----------------- duplicate parent directory prefixes (e.g. config/ and plugins/)
				duplicate				= { bg = inactive, fg = dim, italic = true, },
				duplicate_visible		= { bg = inactive, fg = dim, italic = true, },
				duplicate_selected		= { bg = accent, fg = base, italic = true, },

				----------------- active tab
				buffer_selected       = { bg = accent, fg = base, bold = true, italic = false },
				close_button_selected = { bg = accent, fg = base },
				modified_selected     = { bg = accent, fg = base },

				----------------- uniform filename text (never clashes)
				error            = { bg = inactive, fg = dim },
				error_visible    = { bg = inactive, fg = dim },
				error_selected   = { bg = accent, fg = base, bold = true, italic = false },
				warning          = { bg = inactive, fg = dim },
				warning_visible  = { bg = inactive, fg = dim },
				warning_selected = { bg = accent, fg = base, bold = true, italic = false },
				info             = { bg = inactive, fg = dim },
				info_visible     = { bg = inactive, fg = dim },
				info_selected    = { bg = accent, fg = base, bold = true, italic = false },
				hint             = { bg = inactive, fg = dim },
				hint_visible     = { bg = inactive, fg = dim },
				hint_selected    = { bg = accent, fg = base, bold = true, italic = false },

				----------------- colored icons on inactive tabs, crisp dark icons on active tab
				error_diagnostic            = { bg = inactive, fg = err_fg },
				error_diagnostic_visible    = { bg = inactive, fg = err_fg },
				error_diagnostic_selected   = { bg = accent, fg = err_fg, bold = true },
				warning_diagnostic          = { bg = inactive, fg = warn_fg },
				warning_diagnostic_visible  = { bg = inactive, fg = warn_fg },
				warning_diagnostic_selected = { bg = accent, fg = warn_fg, bold = true },
				info_diagnostic             = { bg = inactive, fg = dim },
				info_diagnostic_visible     = { bg = inactive, fg = dim },
				info_diagnostic_selected    = { bg = accent, fg = base, bold = true },
				hint_diagnostic             = { bg = inactive, fg = dim },
				hint_diagnostic_visible     = { bg = inactive, fg = dim },
				hint_diagnostic_selected    = { bg = accent, fg = base, bold = true },

				------------------- slopes
				separator          = { fg = base, bg = inactive },
				separator_visible  = { fg = base, bg = inactive },
				separator_selected = { fg = base, bg = accent },
			},
		}
	end,
}
