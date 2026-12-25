local comment_separator = require("tools.code-separator")

local keymap = vim.keymap
local opts = { silent = true, remap = true, }
-- silent: avoids the cmd flash thing for keymaps that use the cmd
-- remap: keeps expanding recursive keymaps, so when mapping j -> gj -> G, when pressing j, it goes to G instead of duing the built-in gj behavior

-- ==============| move between windows
opts.desc = "Move to the left window";					keymap.set("n", "<C-h>", "<C-w>h", opts)
opts.desc = "Move to the bottom window";				keymap.set("n", "<C-j>", "<C-w>j", opts)
opts.desc = "Move to the top window";					keymap.set("n", "<C-k>", "<C-w>k", opts)
opts.desc = "Move to the right window";					keymap.set("n", "<C-l>", "<C-w>l", opts)

opts.desc = "Move the cursor up half the page size";	keymap.set("n", "<C-u>", "<C-u>zz", opts)
opts.desc = "Move the cursor down half the page size";	keymap.set("n", "<C-d>", "<C-d>zz", opts)

-- ==============| window management
opts.desc = "Split current window vertically";			keymap.set("n", "<leader>wv", "<C-w>v", opts)
opts.desc = "Split current window horizontally";		keymap.set("n", "<leader>wh", "<C-w>s", opts)
opts.desc = "Make splits equal size";					keymap.set("n", "<leader>we", "<C-w>=", opts)
opts.desc = "Close current split";						keymap.set("n", "<leader>wx", "<cmd>close<CR>", opts)

opts.desc = "Increase current window height by 2";		keymap.set("n", "<C-Up>", "<cmd>resize +2<CR>", opts)
opts.desc = "Decrease current window height by 2";		keymap.set("n", "<C-Down>", "<cmd>resize -2<CR>", opts)
opts.desc = "Make current window narrower by 4";		keymap.set("n", "<C-Left>", "<cmd>vertical resize -4<CR>", opts)
opts.desc = "Make current window wider by 4";			keymap.set("n", "<C-Right>", "<cmd>vertical resize +4<CR>", opts)

-- ==============| buffer management
opts.desc = "Go to next buffer in bufferline";			keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", opts)
opts.desc = "Go to previous buffer in bufferline";		keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", opts)

opts.desc = "Move the buffer tab to the right";			keymap.set("n", "<leader>br", "<cmd>BufferLineMoveNext<CR>", opts)
opts.desc = "Move the buffer tab to the left";			keymap.set("n", "<leader>bl", "<cmd>BufferLineMovePrev<CR>", opts)

opts.desc = "Write current buffer";						keymap.set({"n", "v"}, "<C-s>", "<cmd>write<CR><esc>", opts)
opts.desc = "Close current buffer and window";			keymap.set("n", "<space>bD", "<cmd>bd<CR>", opts)

-- ==============| duplicate lines and selections
opts.desc = "Copy line down";							keymap.set("n", "<A-S-j>", "<cmd>t.<CR>", opts)
opts.desc = "Copy line up";								keymap.set("n", "<A-S-k>", "<cmd>t-1<CR>",  opts)
opts.desc = "Copy selection down";						keymap.set("v", "<A-S-j>", "<cmd>t'><CR>gv", opts)
opts.desc = "Copy selection up";						keymap.set("v", "<A-S-k>", "<cmd>t'<-1<CR>gv", opts)

-- ==============| cursor & selection
opts.desc = "Delete word forward"; opts.remap = false;  keymap.set("n", "df", "dw", opts)
opts.desc = "Delete word backwards"; opts.remap = true;	keymap.set("n", "dw", 'vb"_d', opts)
opts.desc = "Select all text from cursor to top";		keymap.set("n", "<C-a>", "gg<S-v>G", opts)

-- ==============| increment / decrement
opts.desc = "Increment value"; opts.remap = false;		keymap.set("n", "+", "<C-a>", opts)
opts.desc = "Decrement value"; opts.remap = true;		keymap.set("n", "-", "<C-x>", opts)

-- ==============| comment separators 
opts.desc = "Add a line comment separator";				keymap.set("n", "gl", comment_separator.line_separator, opts)
