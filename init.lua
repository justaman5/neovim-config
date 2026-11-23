--vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=4")

vim.opt.number = true

require("config.lazy")

vim.api.nvim_create_user_command("Dashboard", function()
	if vim.bo.modified then
		Snacks.notifier("WARNING!\n\nUnsaved changes in current buffer", { level = "warn" })
	end
	Snacks.dashboard()
end, { desc = "Open snacks dashboard" })
--
--[[
	* treesitter or some kind of it and organize it better to know how to install and uninstall ( NOT INSTALLED )
	* neo-tree for file browsing like a tree explorer ( NOT INSTALLED, WEIRD SHIT HAPPENS WHEN INSTALLING )
	* lazygit for easier git (NOT INSTALLED)
	* bufferline for top bar of open files (INSTALLED, MUST CONFIGURE PROPERLY AND LEARN BETTER HOW IT WORKS LIKE shortcuts)
	* cmake-tools.nvim for fast cmake commands (NOT INSTALLED)
	* blink.cmp for autocomplete for commands and languages (INSTALLED, MUST CONFIGURE WITH CUSTOM LSP)
	* shortcut for returning to the dashboard and add other different shortcuts in here aswell like avoid much symbols + ESC shortcut
	  also learn wtf is the leader key and how to use it
	* smear cursor for animated cursor
	* smooth scrolling neo-scroll and check if snacks already supports it wtf

	* Must learn much better how does snacks.nvim work properly like shortcuts and each package and how they work together and alone and configure them aswell
--]]
