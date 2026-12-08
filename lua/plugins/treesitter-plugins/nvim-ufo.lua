--[[
		nvim-ufo: support folding for treesitter and lsps

			* za to toggle fold on current cursor line
			* zA to toggle all folds on current cusror line

			* zc to close fold on current cursor line
			* zC to close all folds on current cursor line

			* zo to open fold on current cursor line
			* zO to open all folds on current cursor line

			* zR open all folds in file
			* zM close all folds in file
			* zr open folds except kinds
			* zm peek fold lines under cursor

			* recommended use which-key plugin and press "z" and wait a little to show the rest, the documentation is very outdated or thats 
			what it resembles to me so i dont recommend going there to check for keybinds and configuration stuff
--]]

return {
	"kevinhwang91/nvim-ufo",

	dependencies = { "kevinhwang91/promise-async", "nvim-treesitter/nvim-treesitter" }, -- needs treesitter
	lazy = false, -- needs to load at startup ALWAYS

	opts = {
		provider_selector = function()
			return { "treesitter", "indent" }
		end,
	},

	keys = {
		{ "zR", function() require("ufo").openAllFolds() end, desc = "Open all folds" },
		{ "zM", function() require("ufo").closeAllFolds() end, desc = "Close all folds" },
		{ "zr", function() require("ufo").openFoldsExceptKinds() end, desc = "Open folds except kinds" },
		{ "zm", function()
			local winid = require("ufo").peekFoldedLinesUnderCursor()
			if not winid then vim.lsp.buf.hover() end
		end, desc = "Peek fold or LSP hover" },
	},
}
