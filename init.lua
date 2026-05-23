-- BASIC SETTINGS ==============================================================

vim.o.number = true
vim.o.relativenumber = true
vim.o.wrap = false
vim.o.colorcolumn = "81"
vim.o.scrolloff = 10
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.smarttab = true
vim.opt.signcolumn = "yes"
vim.opt.fillchars:append({ eob = " " })
vim.opt.cursorline = true
vim.opt.guicursor = {
  "n-v-c:block-Cursor/lCursor-blinkon500-blinkoff500",
  "i:ver25-Cursor/lCursor-blinkon500-blinkoff500"
}
vim.opt.clipboard = "unnamedplus"

require("config.lazy")

-- MACROS ======================================================================

-- start in insert mode if opening a new file 
vim.api.nvim_create_autocmd("BufNewFile", {
    callback = function()
        if vim.bo.modifiable then
            vim.cmd("startinsert")
        end
    end
})

-- MAPPINGS ====================================================================

vim.keymap.set("n", "<Esc>", "<Cmd>noh<CR><Esc>")

local telescope = require 'telescope.builtin'
vim.keymap.set('n', '<leader>ff', telescope.find_files)
vim.keymap.set('n', '<leader>fg', telescope.live_grep)
vim.keymap.set('n', '<leader>fh', telescope.help_tags)
vim.keymap.set('n', '<leader>fb', telescope.buffers)
vim.keymap.set('n', '<leader>fc', telescope.colorscheme)
vim.keymap.set('n', '<leader>fd', telescope.diagnostics)

vim.keymap.set('n', 'gd', telescope.lsp_definitions)
vim.keymap.set('n', 'gr', telescope.lsp_references)

vim.keymap.set('n', "-", "<CMD>Oil<CR>")

for i = 1, 9 do
  vim.keymap.set('n',
    string.format("<leader>%d", i),
    string.format('<Cmd>BufferLineGoToBuffer %d<CR>' , i)
  )
end

-- THEME =======================================================================

-- require("plugins.joe.yotsuba")

vim.cmd([[ colorscheme Lemons ]])
-- vim.cmd([[ hi Normal guibg=NONE ctermbg=NONE ]])
-- vim.cmd([[ hi LineNr guibg=NONE ctermbg=NONE ]])
-- vim.cmd([[ hi SignColumn guibg=NONE ctermbg=NONE ]])
-- vim.cmd([[ hi EndOfBuffer guibg=NONE ctermbg=NONE ]])

-- NEOVIDE ======================================================================
if vim.g.neovide then
    vim.o.guifont = "RobotoMono Nerd Font:h14" -- text below applies for VimScript
end

