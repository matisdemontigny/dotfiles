local set = vim.keymap.set
vim.g.mapleader = " "

-- write
set("n", "<leader>s", "<cmd>w<cr>", {desc = "Write buffer to file"})
set("n", "<leader>S", "<cmd>wa<cr>", {desc = "Write all buffers to files"})

-- quit
set("n", "<leader>q", "<cmd>wq<cr>", {desc = "Write buffer to file and quit"})
set("n", "<leader>Q", "<cmd>wq<cr>", {desc = "Write all buffers to files and quit"})
