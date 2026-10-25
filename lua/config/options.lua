-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
--
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.cursorline = true

vim.opt.showcmd = true

-- use spaces for tabs and other
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
--vim.opt.softtabstop = 4
vim.opt.shiftround = true
vim.opt.expandtab = true

-- only for windows
vim.opt.shell = "powershell.exe"
vim.opt.shellcmdflag = '-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command'
vim.opt.shellxquote = ''
vim.opt.shellpipe = '| Out-File -Encoding UTF8 %s'
vim.opt.shellredir = '| Out-File -Encoding UTF8 %s'

vim.opt.colorcolumn = '81'

vim.lsp.inlay_hint.enable(false)
