vim.o.number = true
vim.o.relativenumber = true
vim.o.wrap = false
vim.o.colorcolumn = "81"
vim.o.scrolloff = 10

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.smarttab = true

vim.opt.signcolumn = "yes"
vim.opt.fillchars:append({ eob = " " })
vim.opt.cursorline = true
vim.opt.guicursor = {
  "n-v-c:block-Cursor/lCursor-blinkon500-blinkoff500",
  "i:ver25-Cursor/lCursor-blinkon500-blinkoff500"
}

vim.keymap.set("n", "<Esc>", "<Cmd>noh<CR>")
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
