local set = vim.keymap.set
vim.g.mapleader = " "

set("n", "<leader>pv", "<cmd>Ex<cr>", {desc = "Open netrw"})

-- Built-in window navigation (navigate between splits)
set("n", "<C-h>", "<C-w>h", {desc = "Previous window (left)"})
set("n", "<C-j>", "<C-w>j", {desc = "Next window (down)"})
set("n", "<C-k>", "<C-w>k", {desc = "Previous window (up)"})
set("n", "<C-l>", "<C-w>l", {desc = "Next window (right)"})

-- write
set("n", "<leader>s", "<cmd>w<cr>", {desc = "Write buffer to file"})
set("n", "<leader>S", "<cmd>wa<cr>", {desc = "Write all buffers to files"})

-- quit
set("n", "<leader>q", "<cmd>q<cr>", {desc = "Force quit"})
set("n", "<leader>Q", "<cmd>qa<cr>", {desc = "Force quit all"})

-- Change the current directory
-- Useful if you open a file in ~/ first and then want to fuzzy find a specific dir without getting submerged by all your files under ~/
set("n", "<leader>pd", function()
	local new_dir = vim.fn.input("Directory (default \"~\"): ", "", "dir")
	vim.api.nvim_set_current_dir(new_dir) -- "" set dir to ~
	if new_dir == "" then new_dir = "~" end -- prevents from printing nothing after ":"
	print("Current directory set to: " .. new_dir)
end, {desc = "Change project directory"})
