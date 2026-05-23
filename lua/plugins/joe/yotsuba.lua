local colors = {
-- content here will not be touched
-- PATCH_OPEN
Normal = {fg = "#800000", bg = "#F0E0D6"},
Directory = {link = "Normal"},
Identifier = {link = "Normal"},
NormalNC = {link = "Normal"},
["@field"] = {link = "Normal"},
["@keyword"] = {link = "Normal"},
["@label"] = {link = "Normal"},
["@method"] = {link = "Normal"},
["@parameter"] = {link = "Normal"},
["@property"] = {link = "Normal"},
["@punctuation"] = {link = "Normal"},
["@variable"] = {link = "Normal"},
ColorColumn = {fg = "#BFA49B"},
Comment = {fg = "#799B22"},
["@comment"] = {link = "Comment"},
["@text.literal"] = {link = "Comment"},
["@text.todo"] = {link = "Comment"},
Constant = {fg = "#0000F0"},
Boolean = {link = "Constant"},
Character = {link = "Constant"},
Float = {link = "Constant"},
Number = {link = "Constant"},
String = {link = "Constant"},
["@boolean"] = {link = "Constant"},
["@character"] = {link = "Constant"},
["@character.special"] = {link = "Constant"},
["@constant"] = {link = "Constant"},
["@constant.builtin"] = {link = "Constant"},
["@float"] = {link = "Constant"},
["@number"] = {link = "Constant"},
["@string"] = {link = "Constant"},
["@string.escape"] = {link = "Constant"},
["@string.special"] = {link = "Constant"},
CursorColumn = {bg = "#D8BEB6"},
CursorLine = {bg = "#D8BEB6"},
FloatBorder = {bg = "#FFFFF0"},
Function = {fg = "#000080"},
LineNr = {fg = "#800000"},
LineNrAbove = {fg = "#BB8968"},
LineNrBelow = {fg = "#BB8968"},
NonText = {fg = "#BFA49B"},
NormalFloat = {bg = "#FFFFF0"},
Pmenu = {bg = "#FFFFF0"},
PmenuExtra = {link = "Pmenu"},
PmenuKind = {link = "Pmenu"},
PmenuSel = {bg = "#F0E0D6"},
PmenuExtraSel = {link = "PmenuSel"},
PmenuKindSel = {link = "PmenuSel"},
PmenuThumb = {bg = "#BFA49B"},
PmenuSbar = {link = "PmenuThumb"},
Search = {fg = "#FFFFF0", bg = "#117843"},
Type = {fg = "#CC1205"},
Special = {link = "Type"},
StorageClass = {link = "Type"},
Structure = {link = "Type"},
Typedef = {link = "Type"},
VertSplit = {fg = "#BFA49B"},
Visual = {bg = "#D99F91"},
VisualNOS = {bg = "#D99F91"},
WinBar = {fg = "#000000", bg = "#FFFFF0"},
WinBarNC = {fg = "#000000", bg = "#FFFFF0"},
Winseparator = {fg = "#BFA49B"},
["@constructor"] = {fg = "#C55959"},
["@operator"] = {fg = "#C55959"},
-- PATCH_CLOSE
-- content here will not be touched
}

-- colorschemes generally want to do this
vim.cmd("highlight clear")
vim.cmd("set t_Co=256")
vim.cmd("let g:colors_name='yotsuba'")

-- apply highlight groups
for group, attrs in pairs(colors) do
  vim.api.nvim_set_hl(0, group, attrs)
end

