local map = vim.keymap.set

local function telescope(fn, opts)
  return function()
    require("telescope.builtin")[fn](opts)
  end
end

map("n", "<leader>pf", telescope("find_files"), { desc = "Telescope find files" })
map("n", "<leader>gf", telescope("git_files"),  { desc = "Git find files" })
map("n", "<leader>ps", function() require("telescope.builtin").grep_string({ search = vim.fn.input("Search: > ") }) end, { desc = "Grep string" })
