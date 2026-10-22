vim.keymap.set("n", "-", function()
  require("oil").open()
end, { desc = "Отвори Oil в папката на текущия файл" })


require("oil").setup({
  default_file_explorer = true,
  preview_split = "right",
  columns = {
    "icon",
    "size",
    "permissions",
  },

  -- Buffer-local options to use for oil buffers
  buf_options = {
    buflisted = false,
    bufhidden = "hide",
  },
  -- Window-local options to use for oil buffers
  win_options = {
    wrap = true,
    signcolumn = "no",
    cursorcolumn = false,
    foldcolumn = "0",
    spell = false,
    list = false,
    conceallevel = 3,
    concealcursor = "nvic",
  },
  delete_to_trash = false,
  skip_confirm_for_simple_edits = false,
  prompt_save_on_select_new_entry = true,
  cleanup_delay_ms = 2000,
  lsp_file_methods = {
    enabled = true,
    timeout_ms = 1000,
    autosave_changes = false,
  },
  constrain_cursor = "editable",
  watch_for_changes = false,
  keymaps = {
    ["q"] = "actions.close",
    ["u"] = "actions.parent",
    ["~"] = "actions.open_cwd",
    ["c~"] = {
      desc = "Change Neovim working directory to current Oil directory",
      callback = "actions.tcd",
    },
    ["cd"] = {
      desc = "Enter a path to go to a different directory",
      callback = function()
        -- Използва вградения vim.ui.input за въвеждане
        vim.ui.input({ prompt = "Change directory to: ", completion = "dir" }, function(input)
          if input and input ~= "" then
            -- Преобразува пътя в абсолютен, ако е релативен
            local absolute_path = vim.fn.fnamemodify(input, ":p")
            require("oil").open(absolute_path)
          end
        end)
      end,
    },
  },
})
