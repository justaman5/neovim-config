-- Bootstrap lazy.nvim: install it if it's not on disk yet
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local out = vim.fn.system({
    	"git", "clone", "--filter=blob:none", "--branch=stable",
    	"https://github.com/folke/lazy.nvim.git", lazypath,
	})
	-- Show the real git error instead of failing silently later
	if vim.v.shell_error ~= 0 then
		error("Failed to clone lazy.nvim:\n" .. out)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Leader keys must be set BEFORE lazy loads plugins
-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		import = "plugins",
	},
	-- check for plugin updates automatically
	checker = { enabled = true },
	
	-- keep Neovim's bundled treesitter parsers (vimdoc, lua...) available.
	-- this is the fix for your "No parser for language vimdoc" error.
	performance = {
		rtp = {
			paths = { "/usr/lib/x86_64-linux-gnu/nvim" },
		},
	},
})
