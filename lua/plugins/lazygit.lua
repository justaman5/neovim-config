--[[
		lazygit.nvim = tool to add cool UI when using lazygit in neovim
		note that u must have the lazygit package installed via your system's package manager
--]]

----------------------------------// CONFIG \\-------------------------------

local LAZYGIT_KEYS = {
   { "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" }
}

---------------------------------// PLUGIN \\----------------------------------

return {
	"kdheepak/lazygit.nvim",

   lazy = true,
	dependencies = { "nvim-lua/plenary.nvim", }, -- optional for floating window border decoration
	
   cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
   },
   -- setting the keybinding for LazyGit with 'keys' is recommended in
   -- order to load the plugin when the command is run for the first time
   keys = LAZYGIT_KEYS,
}
