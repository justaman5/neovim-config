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

--vim.opt.clipboard:append("unnamedplus") -- work with the system's clipboard

--vim.opt.clipboard = "unnamedplus"

vim.opt.splitright = true
vim.opt.splitbelow = true
