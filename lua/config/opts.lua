vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

--vim.opt.nu = true
--vim.opt.relativenumber = true
--vim.opt.number = true

vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#FFD700", bg = "#2C2C2C", bold = true })

vim.opt.tabstop = 3
vim.opt.softtabstop = 3
vim.opt.shiftwidth = 3
vim.opt.expandtab = false
