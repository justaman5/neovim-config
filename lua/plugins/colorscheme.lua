--[[
		set colorscheme for neovim, using sayori_dark from the doki-theme package for neovim
--]]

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

			hl.LineNr = line_num_style
			hl.LineNrAbove = line_num_style
			hl.LineNrBelow = line_num_style
			hl.SignColumn = { bg = c.bg_dark }

			--symbols match pattern color
			hl.MatchParen = {
				fg = c.cyan, -- symbol color
				bg = c.bg_highlight, -- background color
				bold = true,
			}
			-- make notifications background not transparent
			local groups = {
				"SnacksNotifierInfo",
				"SnacksNotifierWarn",
				"SnacksNotifierError",
				"SnacksNotifierDebug",
				"SnacksNotifierTrace",
				"NotifyBackground",
			}
			for _, group in ipairs(groups) do
				hl[group] = { bg = c.bg_float }
			end
		end,
	},

	config = function(_, opts)
		-- runs after the plugin loads: apply the theme here
		require("tokyonight").setup(opts)
		vim.cmd.colorscheme("tokyonight-night")
		--overwrite the line colors
		vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#FFFFFF", bg = "#3B3B3B", bold = true })
	end,
}
