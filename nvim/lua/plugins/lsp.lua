return {
	"mason-org/mason-lspconfig.nvim", -- automatically vim.lsp.enable("<lsp>") the installed lsp servers
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} }, -- lsp package manager
		"neovim/nvim-lspconfig", -- TODO: socket firewall
	},
	opts = {
		ensure_installed = {'lua_ls'}
	}
}
