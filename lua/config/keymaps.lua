local keymap = vim.keymap

-- move between windows
keymap.set("n", "<C-h>", "<C-w>h")
keymap.set("n", "<C-j>", "<C-w>j")
keymap.set("n", "<C-k>", "<C-w>k")
keymap.set("n", "<C-l>", "<C-w>l")

keymap.set("n", "<C-u>", "<C-u>zz") -- same as below but up
keymap.set("n", "<C-d>", "<C-d>zz") -- combine ctrl + d to move the cursor down half the page size and keeping the cursor centered

-- window management
keymap.set("n", "<leader>wv", "<C-w>v", { desc = "Split window vertically" })
keymap.set("n", "<leader>wh", "<C-w>s", { desc = "Split window horizontally" })
keymap.set("n", "<leader>we", "<C-w>=", { desc = "Make splits equal size" })
keymap.set("n", "<leader>wx", "<cmd>close<CR>", { desc = "Close current split" })

keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Derease window height" })
keymap.set("n", "<C-Left>", ":vertical resize -4<CR>", { desc = "Narrower window" })
keymap.set("n", "<C-Right>", ":vertical resize +4<CR>", { desc = "Wider window" })

-- tab management
keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "Go to next buffer" })
keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Go to previous buffer" })

keymap.set("n", "<leader>br", "<cmd>BufferLineMoveNext<cr>", { desc = "Move the tab buffer to the right.", })
keymap.set("n", "<leader>bl", "<cmd>BufferLineMovePrev<cr>", { desc = "Move the tab buffer to the left."})

keymap.set("n", "<leader>bx", "<cmd>bdelete<CR>", { desc = "Close current buffer" })

-- Duplicate current line down / up in Normal mode
vim.keymap.set("n", "<A-S-Down>", ":t.<CR>", { desc = "Copy line down" })
vim.keymap.set("n", "<A-S-Up>", ":t-1<CR>", { desc = "Copy line up" })

-- Duplicate selected lines down / up in Visual mode
vim.keymap.set("v", "<A-S-Down>", ":t'><CR>gv", { desc = "Copy selection down" })
vim.keymap.set("v", "<A-S-Up>", ":t'<-1<CR>gv", { desc = "Copy selection up" })
