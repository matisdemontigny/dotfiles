return {
	'hrsh7th/nvim-cmp',
	dependencies = {
		'neovim/nvim-lspconfig',
		'hrsh7th/cmp-nvim-lsp',
		'hrsh7th/cmp-buffer',
	},
	config = function()
		local cmp = require'cmp'

		cmp.setup({
			sources = cmp.config.sources({
				{ name = 'nvim_lsp' },
				{ name = 'buffer' },
			})
		})

		vim.lsp.config('*', {
			capabilities = require('cmp_nvim_lsp').default_capabilities()
		})
	end
}
