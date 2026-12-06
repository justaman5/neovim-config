--[[
		vim default options configurations file on load
--]]

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"

vim.opt.tabstop = 3
vim.opt.softtabstop = 3
vim.opt.shiftwidth = 3
vim.opt.expandtab = false

vim.opt.wrap = false -- lines dont wrap, scroll horizontally

vim.opt.signcolumn = "yes" --always reserve space on the right number column for signs

--NOTE: make sure a clipboard tool exists. Neovim doesn't talk to the clipboard directly. It calls a helper program
--		  for wayland use wl-clipboard 
vim.opt.clipboard = "unnamedplus" --works with the system's clipboard

vim.opt.splitright = true
vim.opt.splitbelow = true
