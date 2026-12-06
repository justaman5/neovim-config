--[[
		lazy.nvim = the package manager to manage, install, update... packages 
--]]

-- bootstrap lazy.nvim: install it if it's not on disk yet
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local out = vim.fn.system({
    	"git", "clone", "--filter=blob:none", "--branch=stable",
    	"https://github.com/folke/lazy.nvim.git", lazypath,
	})
	-- show the real git error instead of failing silently later
	if vim.v.shell_error ~= 0 then
		error("Failed to clone lazy.nvim:\n" .. out)
	end
end
vim.opt.rtp:prepend(lazypath)

-- leader keys must be set BEFORE lazy loads plugins
-- make sure to setup `mapleader` and `maplocalleader` before

-- setup lazy.nvim
require("lazy").setup({
	spec = {
		{ import = "plugins.external" },	-- must load external packages first
		{ import = "plugins" },
		{ import = "plugins.treesitter-plugins" },
		{ import = "plugins.lsp" },
		{ import = "plugins.dap"},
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
