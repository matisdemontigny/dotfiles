return {
	'stevearc/oil.nvim',
	---@module 'oil'
	---@type oil.SetupOpts
	-- Optional dependencies
	dependencies = { { "nvim-mini/mini.icons", opts = {} } },
	-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
	lazy = false,
	enabled = false,

	config = function()
		require"oil".setup{
			columns = {
				"icon",
				"permissions",
				"size",
				"mtime"
			},
			watch_for_changes = true,
			-- Removed unused keymaps because it was confilcting with harpoon
			view_options = {show_hidden = true}
		}

		vim.keymap.set("n", "-", "<cmd>Oil<cr>", {desc = "Open parent directory"})
	end
}
