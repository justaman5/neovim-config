--[[
		snipe.nvim: for fast cycling between open buffers, good for when having a lot of buffers open and dont want
					to tab multiple times to go to the necessary buffer and avoid fuzzy finders like snacks.nvim

		i wouldnt keep it but just in case i will.

		<esc> to cancel
		<enter> to enter the buffer
		D deletes the buffer from the list
		V vertical split
		H horizontal split
--]]

return {
	"leath-dub/snipe.nvim",
	keys = {
		{"gb", function () require("snipe").open_buffer_menu() end, desc = "Open Snipe buffer menu"}
	},
	opts = {}
}


