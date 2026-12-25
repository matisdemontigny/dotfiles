return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local h = require"harpoon"
		local set = vim.keymap.set

		h:setup({settings = {save_on_toggle = true}}) -- required

		set("n", "<leader>a", function() h:list():add() end, {desc = "Add to Harpoon list"})
		set("n", ",a", function() h.ui:toggle_quick_menu(h:list()) end, {desc = "Toggle Harpoon list"})

		set("n", ",1", function() h:list():select(1) end)
		set("n", ",2", function() h:list():select(2) end)
		set("n", ",3", function() h:list():select(3) end)
		set("n", ",4", function() h:list():select(4) end)
		set("n", ",5", function() h:list():select(5) end)
	end
}
