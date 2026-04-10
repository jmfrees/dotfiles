-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- vim.keymap.set({ "n", "v" }, ";", ":", { remap = true })
vim.keymap.set({ "n" }, "<CR>", ":noh<CR><CR>", { silent = true }) -- clear highlight
vim.keymap.set({ "n", "i" }, "<Up>", "<NOP>", { silent = true })
vim.keymap.set({ "n", "i" }, "<Down>", "<NOP>", { silent = true })
vim.keymap.set({ "n", "i" }, "<Left>", "<NOP>", { silent = true })
vim.keymap.set({ "n", "i" }, "<Right>", "<NOP>", { silent = true })
vim.keymap.set({ "n" }, "<C-h>", ":KittyNavigateLeft <CR>", { noremap = true, silent = true })
vim.keymap.set({ "n" }, "<C-j>", ":KittyNavigateDown <CR>", { noremap = true, silent = true })
vim.keymap.set({ "n" }, "<C-k>", ":KittyNavigateUp <CR>", { noremap = true, silent = true })
vim.keymap.set({ "n" }, "<C-l>", ":KittyNavigateRight <CR>", { noremap = true, silent = true })
