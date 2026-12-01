--[[
		bufferline.lua = shows a topbar for all active open files/buffers 
--]]

return {
	'akinsho/bufferline.nvim',
	version = "*",
	dependencies = 'nvim-tree/nvim-web-devicons',
	opts = function()
		-- helper: read a color (fg or bg) from a highlight group of the current theme
		local function hl(group, attr)
			local h = vim.api.nvim_get_hl(0, { name = group, link = false })
			return h[attr] and string.format("#%06x", h[attr]) or nil
		end

		local base     = hl("Normal", "bg")     or "#1e1e2e" -- bar background
		local inactive = hl("CursorLine", "bg") or "#2a2a3a" -- inactive tabs
		local dim      = hl("Comment", "fg")    or "#888888" -- inactive text
		local accent   = hl("Keyword", "fg")    or "#ff6b9d" -- active tab color

		return {
			options = {
				indicator = { style = 'none' }, -- the accent color already marks the active tab
				always_show_bufferline = true,
				separator_style = "slope",
			},
			highlights = {
				fill = { bg = base },

				-- inactive tabs
				background         = { bg = inactive, fg = dim },
				buffer_visible     = { bg = inactive, fg = dim },
				close_button       = { bg = inactive, fg = dim },
				modified           = { bg = inactive },

				-- active tab
				buffer_selected    = { bg = accent, fg = base, bold = true, italic = false },
				close_button_selected = { bg = accent, fg = base },
				modified_selected  = { bg = accent, fg = base },

				-- slopes: fg = bar color (makes the "cut"), bg = tab color
				separator          = { fg = base, bg = inactive },
				separator_visible  = { fg = base, bg = inactive },
				separator_selected = { fg = base, bg = accent },
			},
		}
	end,
}
