-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<leader>rr", "<cmd>RustLsp runnables<cr>", { desc = "Rust runnables" })
vim.keymap.set("n", "<leader>rl", "<cmd>RustLsp! runnables<cr>", { desc = "Rerun last runnable" })
