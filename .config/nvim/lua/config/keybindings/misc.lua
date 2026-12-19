local map = vim.keymap.set

map("n", "<leader>cc",
  function() vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1) end,
  { silent = true, desc = "Clear multicursor" })

map("n", "<leader>gh", ":Gitsigns preview_hunk<CR>", {silent = true, desc = "Preview git changes"})
map("n", "<leader>fc", "<C-w>h<C-w>q", { desc = "Close file tree" })
