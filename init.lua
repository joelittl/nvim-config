require("basics")
require("init_lazy")
require("lsp")
require("autocmds")

vim.opt.termguicolors = true
vim.cmd.colorscheme("godot")
-- vim.cmd [[
--   highlight Normal guibg=none
--   highlight NonText guibg=none
--   highlight Normal ctermbg=none
--   highlight NonText ctermbg=none
-- ]]

if vim.g.neovide then
  vim.o.guifont = "RobotoMono Nerd Font:h16"

  vim.g.neovide_padding_top = 8
  vim.g.neovide_padding_bottom = 8
  vim.g.neovide_padding_right = 8
  vim.g.neovide_padding_left = 8
  local normal = string.format("%x",
    vim.api.nvim_get_hl(0, {id=vim.api.nvim_get_hl_id_by_name("Normal")}).bg
  )
  vim.g.neovide_title_background_color = normal
  vim.g.neovide_title_tect_color = normal

  vim.g.neovide_progress_bar_enabled = true
end

