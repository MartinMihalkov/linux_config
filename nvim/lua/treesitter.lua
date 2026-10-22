-- !!!!! DOWNLOAD tree-sitter AND tree-sitter-cli
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

require('nvim-treesitter').setup {
  install_dir = vim.fn.stdpath('data') .. '/site'
}

require('nvim-treesitter').install {'lua', 'rust', 'javascript' }

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'lua', 'rs', 'rust', 'js', 'c', 'cpp' },
  callback = function() 
	vim.treesitter.start()
	vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
	vim.wo[0][0].foldmethod = 'expr'

vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

vim.opt.foldlevelstart=99


vim.diagnostic.config({
	virtual_text = {
		severity = vim.diagnostic.severity.ERROR,
		prefix = '■ ', -- Може да използвате също '█', '▢', '◽' или '🔲' в зависимост от предпочитанията си
		spacing = 4,   -- Брой празни пространства между кода и символа
  },
})

vim.keymap.set('n', 'gl', vim.diagnostic.open_float)
