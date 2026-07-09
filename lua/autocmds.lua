-- start in insert mode if opening a new file 
vim.api.nvim_create_autocmd("BufNewFile", {
  callback = function()
    if vim.bo.modifiable then
      vim.cmd("startinsert")
    end
  end
})

-- disable all italics 
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    local hl_groups = vim.api.nvim_get_hl(0, {})
    for key, hl_group in pairs(hl_groups) do
      if hl_group.italic then
        vim.api.nvim_set_hl(0, key, vim.tbl_extend("force", hl_group, {italic = false}))
      end
    end
  end,
})

-- fast yank/paste to system clipboard on wsl
-- only call win32yank.exe when focus is lost/gained
local is_wsl = true
if is_wsl then
  vim.opt.clipboard = ""
  vim.api.nvim_create_autocmd("FocusGained", {
    pattern = "*",
    command = [[call setreg("@", getreg("+"))]],
  })
  vim.api.nvim_create_autocmd("FocusLost", {
    pattern = "*",
    command = [[call setreg("+", getreg("@"))]],
  })
else
  vim.opt.clipboard = "unnamedplus"
end

-- file dependent indent
local indent = vim.api.nvim_create_augroup("Indentation", {clear = true})
vim.api.nvim_create_autocmd("FileType", {
  group = indent,
  pattern = { "lua", "html", "css", "javascript" },
  callback = function()
    vim.opt.tabstop = 2
    vim.opt.softtabstop = 2
    vim.opt.shiftwidth = 2
  end,
})
