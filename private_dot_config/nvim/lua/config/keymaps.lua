-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.api.nvim_create_autocmd("User", {
  pattern = "ObsidianNoteEnter",
  callback = function(ev)
    vim.keymap.set("n", "<leader>t", "<cmd>ObsidianTemplate<cr>", {
      buffer = ev.buf,
      desc = "Obsidian Template",
    })
  end,
})

-- <C-l> is taken by vim-tmux-navigator, so mirror the default <C-l> behavior
-- (:help CTRL-L-default) on <C-q>: clear search highlight, multicursors, redraw.
vim.keymap.set(
  "n",
  "<C-q>",
  '<Cmd>nohlsearch<Bar>diffupdate<Bar>call nvim_buf_clear_namespace(0, nvim_create_namespace("nvim.multicursor"), 0, -1)<Bar>normal! <C-L><CR>',
  { desc = "Clear multicursors/search highlight and redraw" }
)
