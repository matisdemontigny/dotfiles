return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" }
	},
	config = function()
		local t = require"telescope.builtin"
		local set = vim.keymap.set

		set("n", "<space>fp", t.find_files, {desc = "Find files"})
		set("n", "<space>fg", t.git_files, {desc = "Git files"})
		set("n", "<space>fh", t.help_tags, {desc = "Find help tag"})
		set("n", "<space>fs", t.live_grep, {desc = "Ripgrep file"})
		set("n", "<space>fb", t.buffers, {desc = "Find buffer"})
		set("n", "<space>fn", function()
			t.find_files {cwd = vim.fn.stdpath"config"}
		end, {desc = "Find neovim files"})
	end
}
