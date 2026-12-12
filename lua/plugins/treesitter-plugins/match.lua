--[[
		match.nvim = a minimal plugin to find and replace


		* <Tab>	Switch between search/replace
		* <Esc> / <C-q>	Close UI
		
		Search Window
		* <Up>	Jump to previous match
		* <Down>	Jump to next match
		* <CR>	Switch to replace window
		
		Replace Window
		* <CR>	Replace all matches
		* <Up>	Replace previous match
		* <Down>	Replace next match
		* <C-u>	Undo replacement
		* <C-r>	Redo replacement
--]]

return {
	"ankushbhagats/match.nvim",
	opts = {},
	keys = {
		{"<leader>bf", "<cmd>Match<cr>", desc = "Open find and replace menu (match.nvim)"}
	}
}
