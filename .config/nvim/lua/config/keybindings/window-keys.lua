local map = vim.keymap.set

map("n", "<Tab>",      vim.cmd.bnext,     { silent = true, desc="Next buffer" })
map("n", "<S-Tab>",    vim.cmd.bprevious, { silent = true, desc="Previous buffer" })
map("n", "<leader>q",  vim.cmd.bdelete,   { silent = true, desc="Close window" })
map("n", "<leader>w",  vim.cmd.wa,        { silent = true, desc="Save" })
map("n", "<leader>x",  vim.cmd.wqa,       { silent = true, desc="Close without saving" })
map("n", "<leader>co", vim.cmd.bwipeout,  { silent = true, desc="Close all windows"})


map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

map("n", "<C-f>", "<Cmd>edit %:p:h<CR>", { silent = true })
map("n", "<leader>vv", vim.cmd.vsplit, { silent = true, desc = "Vertical split" })
map("n", "<leader>hh", vim.cmd.split,  { silent = true, desc = "Horizontal split" })
