vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    -- Изчаква съвсем малко (100ms) след прикачването на LSP и обновява диагностиката
    vim.defer_fn(function()
      if vim.api.nvim_buf_is_valid(args.buf) then
        vim.diagnostic.show(nil, args.buf)
      end
    end, 100)
  end,
})


vim.keymap.set('n', 'gf', vim.lsp.buf.format, { desc = 'Format document' })
-- vim.keymap.set('n', 'gR', vim.lsp.buf.references, { desc = 'LSP Reference' })

-- Поиск ссылок через Telescope
vim.keymap.set('n', 'gr', require('telescope.builtin').lsp_references, { desc = 'Telescope: LSP ссылки' })

