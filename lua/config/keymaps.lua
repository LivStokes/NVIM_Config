-- Define custom keyboard shortcuts using vim.keymap.set()

vim.g.mapleader = " "           -- Makes 'Space bar' key start the shortcuts
vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })



