local betterTerm = require('betterTerm')


require('betterTerm').setup({
    display = "split",      -- стъпва като разделен прозорец, а не плаващ
    position = "bot",       -- отваря се най-отдолу (bottom)
    size = 15,              -- фиксирана височина от 15 реда (за да виждате редактора)
    startInserted = true,   -- автоматично влиза в режим на писане
	new_tab_mapping = "<C-n>",      -- Комбинация за нов таб докато сте ВЪТРЕ в терминала
	jump_tab_mapping = "<A-$tab>",
})

vim.keymap.set({"n", "t"}, "<C-t>", function() betterTerm.open() end, { desc = "Toggle terminal" })

-- Излизане от Terminal mode в Normal mode с едно натискане на Escape
vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { desc = "Escape Terminal Mode" })


-- Преминаване към следващ таб (напред)
vim.keymap.set({'n', 't'}, '<M-h>', function() betterTerm.cycle(false) end, { desc = "Next Terminal Tab" })

-- Bring in the betterTerm API
local betterTerm = require('betterTerm')

-- 1. Keymap to CLOSE the current terminal tab
vim.keymap.set({'n', 't'}, '<C-q>', function()
    -- Dynamically finds and closes the active terminal ID
    local current_id = betterTerm.current_id or 1
    betterTerm.close(current_id)
end, { desc = "Terminal: Close current tab" })


-- От Terminal Mode
vim.keymap.set('t', '<C-h>', [[<C-\><C-n><C-w>h]], { desc = "Escape and Go to Left Window" })
vim.keymap.set('t', '<C-j>', [[<C-\><C-n><C-w>j]], { desc = "Escape and Go to Lower Window" })
vim.keymap.set('t', '<C-k>', [[<C-\><C-n><C-w>k]], { desc = "Escape and Go to Upper Window" })
vim.keymap.set('t', '<C-l>', [[<C-\><C-n><C-w>l]], { desc = "Escape and Go to Right Window" })
