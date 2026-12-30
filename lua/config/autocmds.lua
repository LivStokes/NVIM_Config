-- Remembers the line of edit when quitting file and reopening it.
-- BufReadPost means "just after a file opens". 
-- g`" jumps to where your cursor was when you last left that file. Neovim already saves that position for you.
-- silent! hides the error if the saved line no longer exists, for example because the file got shorter.

vim.api.nvim_create_autocmd("BufReadPost", {
  command = [[silent! normal! g`"]],
})
