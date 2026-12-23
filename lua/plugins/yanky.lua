--[[
		yanky.nvim = for easier and better yanking and pasting text

		open the yanking history with  <leader>yh and the rest of the keybinds
		are just overrides to the default neovim keybinds i think.
--]]

return {
	"gbprod/yanky.nvim",
	opts = {
		ring = {
			history_length = 20, -- default is 100, i dont need that much
		},
		highlight = {
			on_put = true,
			on_yank = true,
			timer = 200, -- time in ms
		},
	},

	-- the plugin doesnt come with default keybinds, i must set them myself
	keys = {
		{ "<leader>yh", "<cmd>YankyRingHistory<cr>", mode = { "n", "x" }, desc = "Open Yank History" },
		{ "y", "<Plug>(YankyYank)", mode = { "n", "x" }, desc = "Yank text" },
		{ "p", "<Plug>(YankyPutAfter)", mode = { "n", "x" }, desc = "Put yanked text after cursor" },
		{ "P", "<Plug>(YankyPutBefore)", mode = { "n", "x" }, desc = "Put yanked text before cursor" },
		{ "gp", "<Plug>(YankyGPutAfter)", mode = { "n", "x" }, desc = "Put yanked text after cursor and leave cursor after" },
		{ "gP", "<Plug>(YankyGPutBefore)", mode = { "n", "x" }, desc = "Put yanked text before cursor and leave cursor after" },
		{ "<c-p>", "<Plug>(YankyPreviousEntry)", desc = "Select previous entry through yank history" },
		{ "<c-n>", "<Plug>(YankyNextEntry)", desc = "Select next entry through yank history" },
	},
}
