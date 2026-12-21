return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" }
	},
	config = function()
		local t = require"telescope.builtin"
		local set = vim.keymap.set

		set("n", "<space>pf", t.find_files, {desc = "Project files"}) -- keymap theprimeagen
		set("n", "<space>pg", t.git_files, {desc = "Project git files"})
		set("n", "<space>ps", t.live_grep, {desc = "Project ripgrep"})
		set("n", "<space>th", t.help_tags, {desc = "Find help tag"})
		set("n", "<space>tb", t.buffers, {desc = "Find buffer"})
		set("n", "<space>tr", t.oldfiles, {desc = "Find oldfiles"})
		set("n", "<space>tc", function()
			t.find_files {cwd = vim.fn.stdpath"config"}
		end, {desc = "Find config files"})
	end
}
