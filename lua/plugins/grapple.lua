--[[
		grapple.nvim: modern replacement to harpoon, 
				keybinds r specified below, lazy to put them properly here.
--]]

return {
	"cbochs/grapple.nvim",
    dependencies = { { "nvim-tree/nvim-web-devicons", lazy = true } },

	keys = {
		{ "<leader>bt", "<cmd>Grapple toggle<cr>", desc = "Toggle tag on file" },
        { "<leader>bm", "<cmd>Grapple toggle_tags<cr>", desc = "Toggle tags menu" },

        { "<leader>b1", "<cmd>Grapple select index=1<cr>", desc = "Select first tag" },
        { "<leader>b2", "<cmd>Grapple select index=2<cr>", desc = "Select second tag" },
        { "<leader>b3", "<cmd>Grapple select index=3<cr>", desc = "Select third tag" },
        { "<leader>b4", "<cmd>Grapple select index=4<cr>", desc = "Select fourth tag" },

        { "<leader>bn", "<cmd>Grapple cycle_tags next<cr>", desc = "Go to next tag" },
        { "<leader>bp", "<cmd>Grapple cycle_tags prev<cr>", desc = "Go to previous tag" },
	}
}
