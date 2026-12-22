vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function()
    if vim.api.nvim_buf_is_valid(1)
      and vim.api.nvim_buf_get_name(1) == ""
      and vim.api.nvim_buf_is_loaded(1)
    then
      vim.cmd("bwipeout 1")
    end
  end,
})
