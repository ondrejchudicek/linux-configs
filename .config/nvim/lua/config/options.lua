-- Options are automatically loaded before lazy.nvim startup.
require("config.remote_clipboard").setup()

vim.opt.clipboard = "unnamedplus"
vim.opt.relativenumber = false
vim.g.autoformat = false
