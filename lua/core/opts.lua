--[[
		Neovim default options
--]]

-- ===============| leader keys
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- ===============| ui
vim.opt.termguicolors = true          -- 24-bit colors, i think its automatically detected and enabled but just in case
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true             -- highlight current line
vim.opt.cursorlineopt = "number"
vim.opt.signcolumn = "yes"            -- always reserve space for signs
vim.opt.wrap = false                  -- no line wrapping, scroll horizontally
vim.opt.cmdheight = 0
vim.opt.mouse = ""                    -- disable mouse support
vim.opt.scrolloff = 5             -- min lines to show above and below the cursor
--vim.opt.winborder = "rounded"     -- needs Neovim 0.11+

-- ===============| tabs & indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false             -- use real tabs, not spaces
vim.opt.smartindent = true

-- ==============| splits
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.laststatus = 3            -- one status bar for all splits

-- ==============| clipboard
-- neovim doesn't talk to the system's clipboard directly, it calls a helper program.
-- for wayland use wl-clipboard.
vim.opt.clipboard = "unnamedplus"

-- ==============| folds
-- foldcolumn 0: icons still show for folded sections, but no gutter is reserved.
vim.opt.fillchars = {
	eob        = ' ',
	fold       = ' ',
	foldopen   = '',
	foldsep    = ' ',
	foldinner  = ' ',
	foldclose  = '',
}
vim.opt.foldcolumn = '0'
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true

-- =============| files, backups & undo
vim.opt.writebackup = false           -- no backup before writing
vim.opt.swapfile = false              -- no swap files
vim.opt.undofile = true               -- persistent undo
vim.opt.undolevels = 600			  -- maximum undo steps kept in memory
vim.opt.undodir = vim.fn.expand("~/.cache/nvim/undodir")
