require("basics")
require("init_lazy")
require("lsp")
require("autocmds")

vim.opt.termguicolors = true
vim.cmd.colorscheme("godot")
vim.cmd [[
  highlight Normal guibg=none
  highlight NonText guibg=none
  highlight Normal ctermbg=none
  highlight NonText ctermbg=none
]]

