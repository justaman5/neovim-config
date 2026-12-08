--[[
		mini.comment: simple, lightweight and fast plugin to comment single lines (doesnt support block comments) and works with treesitters but not necessary
		keybinds:
			gcc -- togle comment on current line
			gc -- toggle comment on lines selected on visual mode
				gc -> has more functionallity that i need to fully check, go here https://github.com/nvim-mini/mini.nvim/blob/main/readmes/mini-comment.md
--]]


return {
	"nvim-mini/mini.comment",
	version = false,
}
