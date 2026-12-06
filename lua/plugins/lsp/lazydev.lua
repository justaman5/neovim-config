--[[
		lazydev.nvim: tells to the lua_ls where do all the neovim api and files and docs live so it can find it
--]]

return {
	"folke/lazydev.nvim",
	ft = "lua", -- only loads for Lua files
	opts = {
		library = {
			{ path = "${3rd}/luv/library", words = { "vim%.uv" } }, -- types for vim.uv
		},
	},
}
