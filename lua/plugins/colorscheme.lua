--[[
		set colorscheme for neovim, using sayori_dark from the doki-theme package for neovim
--]]

local NOTIFICATIONS_COLOR_GROUPS = {
	"SnacksNotifierInfo",
	"SnacksNotifierWarn",
	"SnacksNotifierError",
	"SnacksNotifierDebug",
	"SnacksNotifierTrace",
	"NotifyBackground",
}

return {
	"folke/tokyonight.nvim",

	lazy = false, -- load at startup, no lazy
	priority = 1000, -- HACK: make it load first to avoid some visual bugs specified in docs

	opts = {
		transparent = true,
		styles = {
			sidebars = "dark",
			floats = "dark",
		},

		on_highlights = function(hl, c)
			-- line numbers color
			local line_num_style = { fg = c.fg_dark, bg = c.bg_dark, bold = false }

			hl.LineNr =			line_num_style -- standard line numbers when relative numbers r off
			hl.LineNrAbove =	line_num_style -- style to relative numbers above
			hl.LineNrBelow =	line_num_style -- style to relative numbers below
			hl.SignColumn =	{ bg = c.bg_dark } -- background color of the sign column (holds git diff bars, lsp errors/warns icons and such)
			hl.CursorLineNr = { fg = "#FFFFFF", bg = c.bg_highlight, bold = true } -- the line where your cursor is currently on right now

			hl.SnacksInputNormal =			{ bg = c.bg_float, fg = c.fg }
			hl.SnacksInputBorder =			{ bg = c.bg_float, fg = c.border_highlight }
			hl.SnacksInputTitle =			{ bg = c.bg_float, fg = c.border_highlight }
			hl.SnacksNotifierHistory =		{ bg = c.bg_float, fg = c.fg}

			hl.NoiceCmdlinePopup =			{ bg = c.bg_float }
			hl.NoiceCmdlinePopupBorder =	{ bg = c.bg_float, fg = c.border_highlight, }
			hl.NoiceCmdlineIcon =			{ bg = c.bg_float, fg = c.border_highlight, }

			hl.LazyGitBorder =				{ bg = c.bg_float, fg = c.border_highlight, }
			hl.LazyGitFloat =					{ bg = c.bg_float, fg = c.fg, }

			--symbols match pattern color
			hl.MatchParen = {
				fg = c.fg_dark,			-- symbol color
				bg = c.bg_dark,		-- background color
				bold = true,
			}
			-- make notifications background not transparent
			for _, group in next, NOTIFICATIONS_COLOR_GROUPS do hl[group] = { bg = c.bg_float } end
		end,
	},

	config = function(_, opts)
		-- runs after the plugin loads: apply the theme here
		require("tokyonight").setup(opts)
		vim.cmd("colorscheme tokyonight-night")
	end,
}
