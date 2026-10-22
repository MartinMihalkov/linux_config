vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.clipboard = "unnamedplus"
vim.opt.undofile = true
vim.opt.tabstop = 2      -- Брой колони, които заема един символ за табулация (\t)
vim.opt.softtabstop = 2  -- Брой интервали, които се вмъкват/изтриват при натискане на Tab/Backspace
vim.opt.shiftwidth = 2   -- Брой интервали при автоматично отместване (например с >> или <<)
vim.opt.expandtab = true -- Превръща табулациите в интервали

-- Навигация между прозорци от Normal Mode
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = "Go to Left Window" })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = "Go to Lower Window" })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = "Go to Upper Window" })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = "Go to Right Window" })

vim.keymap.set('n', '<space>', ':', { desc = 'Open command prompt' })

-- gy във Visual mode (x) копира само маркирания текст (няколко символа или думи)
vim.keymap.set("x", "gy", [["+y]], { desc = "Copy selection to system clipboard" })

-- gy в Normal mode (n) копира целия текущ ред
vim.keymap.set("n", "gy", [["+yy]], { desc = "Copy whole line to system clipboard" })

vim.keymap.set({"n", "x" }, "p", [["+p]], { desc = "Copy whole line to system clipboard" })

-- d и dd винаги да трият без записване в клипборда
vim.keymap.set({'n', 'v'}, 'd', '"_d')
vim.keymap.set('n', 'dd', '"_dd')

-- c и cc винаги да променят без записване в клипборда
vim.keymap.set({'n', 'v'}, 'c', '"_c')
vim.keymap.set('n', 'cc', '"_cc')

-- Бонус: Направете същото и за главните букви D и C
vim.keymap.set({'n', 'v'}, 'D', '"_D')
vim.keymap.set({'n', 'v'}, 'C', '"_C')


-- x винаги да трие без записване в клипборда (Normal и Visual режим)
vim.keymap.set({ "n"}, "x", '"_x', { desc = "Delete character/selection without copying" })
