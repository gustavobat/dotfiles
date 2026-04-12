-- Nvim-tree
local ok, nvimtree = pcall(require, "nvim-tree")
if not ok then
  return
end

nvimtree.setup({
  disable_netrw = true,
  hijack_netrw = true,
})

-- Key mappings
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
vim.keymap.set("n", "<leader>ec", ":NvimTreeCollapse<CR>", { desc = "Collapse file explorer" })
vim.keymap.set("n", "<leader>er", ":NvimTreeRefresh<CR>", { desc = "Refresh file explorer" })

vim.keymap.set("n", "<leader>ep", function()
  require("nvim-tree.api").tree.change_root_to_parent()
end, { desc = "Change tree root to parent directory" })

vim.keymap.set("n", "<leader>ed", function()
  require("nvim-tree.api").tree.change_root_to_node()
end, { desc = "Change tree root to selected directory" })
