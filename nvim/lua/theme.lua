vim.o.background = 'dark'

local c = require('vscode.colors').get_colors()
require('vscode').setup({
    transparent = true,
    italic_comments = true,
    italic_inlayhints = true,
    underline_links = true,
    disable_nvimtree_bg = true,
    terminal_colors = true,
    group_overrides = {
        Cursor = { fg=c.vscDarkBlue, bg=c.vscLightGreen, bold=true },
    }
})
vim.cmd.colorscheme "vscode"

-- Required for nvim to distiguish the cursor line and add different colors for it.
vim.o.cursorline = true

-- Промяна на цвета на относителните редове (напр. сив текст)
vim.api.nvim_set_hl(0, 'LineNr', { fg = '#888888', bg = 'NONE' })

-- Промяна на цвета на текущия ред (напр. ярък жълт текст)
vim.api.nvim_set_hl(0, 'CursorLineNr', { fg = '#E5C07B', bold = true })


