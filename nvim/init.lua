vim.pack.add({
  { src = 'https://github.com/mofiqul/vscode.nvim' },
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter' },
  { src = 'https://github.com/neovim/nvim-lspconfig' },
  { src = 'https://github.com/saghen/blink.lib' },
  { src = 'https://github.com/saghen/blink.cmp' },
  { src = 'https://github.com/CRAG666/betterTerm.nvim' },
  { src = 'https://github.com/stevearc/oil.nvim' },
  { src = 'https://github.com/nvim-telescope/telescope.nvim' },
  { src = 'https://github.com/nvim-lua/plenary.nvim' },
  { src = 'https://github.com/nvim-telescope/telescope-fzf-native.nvim' },
  { src = 'https://github.com/windwp/nvim-autopairs' },
})
require('theme')
require('general')
require('treesitter')
require('autopairs')

require('lsp.rust')
require('lsp.lua')
require('lsp.yaml')
require('lsp.docker')
require('lsp.python')

require('lsp.general')

require('blink')

require('terminal')

require('oil-config')

require('telescope-config')
