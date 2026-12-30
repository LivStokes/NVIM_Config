vim.g.mapleader = " "           -- Makes 'Space bar' key start the shortcuts

vim.o.number = true             -- Shows line numbers
vim.o.relativenumber = true     -- Counts lines from cursor
vim.o.expandtab = true          -- Indent with spaces when hit tab
vim.o.shiftwidth = 4            -- Indents by 4 columns with >>, << and auto-indent
vim.o.tabstop = 4		        -- Displays tab character as 4 columns wide
vim.o.ignorecase = true         -- Case-insensitive search
vim.o.smartcase = true          -- Case-insensitive unless you type a capital
vim.o.undofile = true           -- Save undo 'u' so works after closing and reopening a file
vim.o.clipboard = "unnamedplus" -- y, p, d and x use the system clipboard
vim.opt.termguicolors = true    -- Full colours in terminal
vim.cmd.colorscheme("vim")      -- Fun colour scheme

require("config.lazy")
require("config.keymaps")
require("config.autocmds")

