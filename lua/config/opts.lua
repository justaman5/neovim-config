--[[
		vim default options configurations file on load
--]]

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false

vim.opt.wrap = false -- lines dont wrap, scroll horizontally

vim.opt.signcolumn = "yes" --always reserve space on the right number column for signs

--NOTE: make sure a clipboard tool exists. Neovim doesn't talk to the clipboard directly. It calls a helper program
--		for wayland use wl-clipboard 
vim.opt.clipboard = "unnamedplus" --works with the system's clipboard

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.o.fillchars = {
 	eob = ' ', -- character after the line
 	fold = ' ',
 	foldopen = '', -- for open folds
 	foldsep = ' ',
 	foldinner = ' ',
	foldclose = '' -- for closed folds 
}

-- size of the fold column 0 > for fold icons to appear, they still with 0 appear in code atleast only for folded sections
-- maybe cuz some other plugin overrides it, but i put it at 0 cuz they appear in dashboard and i dont know any possible way to disable only for them
vim.o.foldcolumn = '0'

vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true -- enable folding by default 
