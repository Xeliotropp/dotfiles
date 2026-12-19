local map = vim.keymap.set

map("n", "gD", vim.lsp.buf.declaration, { noremap = true, silent = true })
map("n", "gd", vim.lsp.buf.definition, { noremap = true, silent = true })

map("n", "<leader>K",  vim.lsp.buf.hover,         { desc = "Show information" })
map("n", "<leader>rn", vim.lsp.buf.rename,        { desc = "Rename" })
map("n", "<leader>ff", vim.lsp.buf.format,        { desc = "File format" })
map("n", "<leader>ca", vim.lsp.buf.code_action,   { desc = "Code action" })
map("n", "<leader>e",  vim.diagnostic.open_float, { silent = true, desc = "Show errors" })
