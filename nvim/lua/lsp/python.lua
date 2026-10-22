-- 1. Configure Pyright with strict type checking
-- vim.lsp.config('pyright', {
--   settings = {
--     python = {
--       analysis = {
--         autoSearchPaths = true,
--         useLibraryCodeForTypes = true,
--         -- This activates strict type checking
--         typeCheckingMode = "strict",
--       },
--     },
--   },
-- })

-- 2. Auto-activate the server when opening Python files

vim.lsp.enable("pyright")

-- 2. Ruff for Auto-Formatting & Style Rules (Removes semicolons)
vim.lsp.config('ruff', {})
vim.lsp.enable('ruff')

