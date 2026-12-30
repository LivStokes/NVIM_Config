local path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(path) then
  vim.fn.system({ "git", "clone", "--branch=stable", "https://github.com/folke/lazy.nvim", path })
end

vim.opt.rtp:prepend(path)
require("lazy").setup("plugins")
