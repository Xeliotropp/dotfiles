local map = vim.keymap.set

local function harpoon(fn)
 return function()
    fn(require("harpoon"))
 end
end


map("n", "<leader>ha", harpoon(function(h) h:list():add() end),                         { desc = "Harpoon add file" })

for i = 1, 5 do
  map("n", "<C-" .. i .. ">", harpoon(function(h) h:list():select(i) end), { desc = "Harpoon file " .. i })
end

map("n", "<C-e>",      harpoon(function(h) h.ui:toggle_quick_menu(h:list()) end), { desc = "Harpoon menu" })
map("n", "<C-S-P>",    harpoon(function(h) h:list():prev() end),                        { desc = "Harpoon prev" })
map("n", "<C-S-N>",    harpoon(function(h) h:list():next() end),                        { desc = "Harpoon next" })
