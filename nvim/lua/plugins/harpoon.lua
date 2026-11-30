return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local h = require"harpoon"
		local set = vim.keymap.set

		h:setup({settings = {save_on_toggle = true}}) -- required

		set("n", "<leader>a", function() h:list():add() end, {desc = "Add to Harpoon list"})
		set("n", "<leader>A", function() h.ui:toggle_quick_menu(h:list()) end, {desc = "Toggle Harpoon list"})

		set("n", "<leader>1", function() h:list():select(1) end)
		set("n", "<leader>2", function() h:list():select(2) end)
		set("n", "<leader>3", function() h:list():select(3) end)
		set("n", "<leader>5", function() h:list():select(5) end)
		set("n", "<leader>5", function() h:list():select(5) end)
	end
}
