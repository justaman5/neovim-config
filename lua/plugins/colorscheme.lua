-- --[[
-- 		set colorscheme for neovim
-- --]]

-- -- ========| CONFIG |============================================================

local NOTIFICATIONS_COLOR_GROUPS = {
	"SnacksNotifierInfo",
	"SnacksNotifierWarn",
	"SnacksNotifierError",
	"SnacksNotifierDebug",
	"SnacksNotifierTrace",
	"NotifyBackground",
}

--override colors here
---@class colors ColorScheme
local function set_colors(colors)
	colors.blue = "#49a1ff"
end

-- override highlight groups here
---@param hl tokyonight.Highlights
---@param c ColorScheme
local function set_highlights(hl, c)
	-- line numbers color
	local line_num_style = { fg = c.fg_dark, bg = c.bg_dark, bold = false }

	hl.LineNr =						line_num_style -- standard line numbers when relative numbers r off
	hl.LineNrAbove =				line_num_style -- style to relative numbers above
	hl.LineNrBelow =				line_num_style -- style to relative numbers below
	hl.SignColumn =					{ bg = c.bg_dark } -- background color of the sign column (holds git diff bars, lsp errors/warns icons and such)
	hl.CursorLineNr =				{ fg = "#FFFFFF", bg = c.bg_highlight, bold = true } -- the line where your cursor is currently on right now

	hl.NormalFloat =				{ bg = c.bg_dark, fg = c.fg, }
	hl.FloatBorder =				{ bg = c.bg_dark, fg = c.border_highlight, }
	hl.MoreMsg =					{ bg = c.bg_dark, fg = c.border_highlight, }

	hl.SnacksInputNormal =			{ bg = c.bg_float, fg = c.fg }
	hl.SnacksInputBorder =			{ bg = c.bg_float, fg = c.border_highlight }
	hl.SnacksInputTitle =			{ bg = c.bg_float, fg = c.border_highlight }
	hl.SnacksNotifierHistory =		{ bg = c.bg_float, fg = c.fg}

	hl.NoiceCmdlinePopup =			{ bg = c.bg_float }
	hl.NoiceCmdlinePopupBorder =	{ bg = c.bg_float, fg = c.border_highlight, }
	hl.NoiceCmdlineIcon =			{ bg = c.bg_float, fg = c.border_highlight, }
	hl.NoiceMini =					{ bg = c.bg_float, fg = c.border_highlight, }
	hl.NoiceConfirm =				{ bg = c.bg_float, fg = c.border_highlight, }

	hl.LazyGitBorder =				{ bg = c.bg_float, fg = c.border_highlight, }
	hl.LazyGitFloat =				{ bg = c.bg_float, fg = c.fg, }

	hl.ClangdInactiveRegions =		{ fg = c.dark3, italic = true } -- for clangd inactive regions

	--symbols match pattern color
	hl.MatchParen = {
		fg = c.fg_dark,		-- symbol color
		bg = c.bg_dark,		-- background color
		bold = true,
	}
	-- make notifications background not transparent
	for _, group in next, NOTIFICATIONS_COLOR_GROUPS do hl[group] = { bg = c.bg_float } end
end

-- ==========| PLUGIN |=========================================================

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

		on_colors = set_colors,
		on_highlights = set_highlights
	},

	config = function(_, opts)
		-- runs after the plugin loads: apply the theme here
		require("tokyonight").setup(opts)
		vim.cmd("colorscheme tokyonight-night")
	end,
}

-- ---@param c CtpColors<CtpColor>
-- ---@return table<string, table<string, string>>
-- local function custom_highlights(c)
-- 	-- line numbers color
-- 	local hl = {}
--
-- 	hl.LineNr = { fg = c.overlay0, bg = c.mantle }
-- 	hl.LineNrAbove = { fg = c.overlay0, bg = c.mantle }
-- 	hl.LineNrBelow = { fg = c.overlay0, bg = c.mantle }
-- 	hl.SignColumn = { bg = c.mantle }
-- 	hl.CursorLineNr = { fg = c.lavender, bg = c.surface1, bold = true }
--
-- 	hl.NormalFloat = { bg = c.mantle, fg = c.text }
-- 	hl.FloatBorder = { bg = c.mantle, fg = c.blue }
-- 	hl.MoreMsg = { bg = c.mantle, fg = c.blue }
--
-- 	hl.SnacksInputNormal = { bg = c.mantle, fg = c.text }
-- 	hl.SnacksInputBorder = { bg = c.mantle, fg = c.blue }
-- 	hl.SnacksInputTitle = { bg = c.mantle, fg = c.blue }
-- 	hl.SnacksNotifierHistory = { bg = c.mantle, fg = c.text }
--
-- 	hl.NoiceCmdlinePopup = { bg = c.mantle }
-- 	hl.NoiceCmdlinePopupBorder = { bg = c.mantle, fg = c.blue }
-- 	hl.NoiceCmdlineIcon = { bg = c.mantle, fg = c.blue }
-- 	hl.NoiceMini = { bg = c.mantle, fg = c.blue }
-- 	hl.NoiceConfirm = { bg = c.mantle, fg = c.blue }
--
-- 	hl.LazyGitBorder = { bg = c.mantle, fg = c.blue }
-- 	hl.LazyGitFloat = { bg = c.mantle, fg = c.text }
--
-- 	hl.ClangdInactiveRegions = { fg = c.overlay1, italic = true }
--
-- 	hl.MatchParen = {
-- 		fg = c.mauve,
-- 		bg = c.surface0,
-- 		bold = true,
-- 	}
--
-- 	for _, group in next, NOTIFICATIONS_COLOR_GROUPS do hl[group] = { bg = c.mantle } end
--
-- 	return hl
-- end
--
-- return {
-- 	"catppuccin/nvim",
-- 	name = "catppuccin",
--
-- 	lazy = false,
-- 	priority = 1000,
--
-- 	opts = {
-- 		flavour = "mocha",
-- 		transparent_background = true,
--
-- 		custom_highlights = custom_highlights,
-- 	},
--
-- 	config = function(_, opts)
-- 		require("catppuccin").setup(opts)
-- 		vim.cmd("colorscheme catppuccin-nvim")
-- 	end
-- }
