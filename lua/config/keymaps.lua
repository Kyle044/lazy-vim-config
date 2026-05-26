-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Force Ctrl+/ to toggle the integrated terminal using Snacks
vim.keymap.set({ "n", "t" }, "<C-/>", function()
  Snacks.terminal.toggle()
end, { desc = "Toggle Terminal" })

-- Fallback for terminals that read Ctrl+/ as Ctrl+_
vim.keymap.set({ "n", "t" }, "<C-_>", function()
  Snacks.terminal.toggle()
end, { desc = "Toggle Terminal (Fallback)" })

local builtin = require("telescope.builtin")

-- VS Code Ctrl+P
vim.keymap.set("n", "<C-p>", builtin.find_files, { desc = "Find Files" })

-- VS Code Ctrl+Shift+F
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Search Text" })

-- escape on terminal
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]])

vim.keymap.set("n", "<leader>gg", "<cmd>Neogit<cr>", { desc = "Open Neogit" })
