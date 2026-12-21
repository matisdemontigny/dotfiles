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

		set("n", ",h", function() h:list():select(1) end)
		set("n", ",t", function() h:list():select(2) end)
		set("n", ",n", function() h:list():select(3) end)
		set("n", ",s", function() h:list():select(4) end)
	end
}
