local parsers = {
	'arduino',
	'asm',
	'nasm',
	'bash',
	'c',
	'cpp',
	'cmake',
	'css',
	'dockerfile',
	'go',
	'html',
	'json',
	'lua',
	'markdown',
	'nix',
	'python',
	'rust',
	'svelte',
	'tsx',
	'jsx'
}

return {
	'nvim-treesitter/nvim-treesitter',
	lazy = false,
	build = ':TSUpdate',
	config = function()
		require'nvim-treesitter'.install(parsers)

		vim.api.nvim_create_autocmd('FileType', {
			pattern = { '<filetype>' },
			callback = function()
				vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
				vim.wo[0][0].foldmethod = 'expr'
				vim.treesitter.start()
			end,
		})
	end
}
