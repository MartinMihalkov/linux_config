local cmp = require('blink.cmp')
cmp.build():pwait()
cmp.setup({
	keymap = {
		['<C-j>'] = { 'select_next' },
		['<C-k>'] = { 'select_prev' },
		['<Tab>'] = { 'snippet_forward', 'fallback' },
		['<Enter>'] = { 'accept', 'fallback' },
	},
})
