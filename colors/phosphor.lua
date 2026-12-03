-- ANSI colors sampled from the two swatch rows in the reference image.
local ansi = {
  "#142314",
  "#cf9a5f",
  "#4fd24f",
  "#a5dc5f",
  "#55b884",
  "#8fce74",
  "#5fdcb0",
  "#8fc48f",
  "#3f6b3f",
  "#e5b578",
  "#74e874",
  "#bfeb82",
  "#77d1a2",
  "#aade92",
  "#82edc6",
  "#d2f5d2",
}

local colors = {
  background = "#0a120c",
  surface = "#080f0a",
  hover = "#111a12",
  border = "#304632",
  text = "#a8e5a8",
  muted = "#618863",
  accent = "#58f158",
  selection = "#1e4020",
  selected_text = ansi[16],
}

local amber, green, lime, teal, cyan = ansi[2], ansi[3], ansi[4], ansi[5], ansi[7]
local bright_amber, bright_green, bright_lime, bright_teal, bright_cyan = ansi[10], ansi[11], ansi[12], ansi[13], ansi[15]

vim.o.background = "dark"
vim.cmd("highlight clear")
vim.g.colors_name = "phosphor"

local highlights = {
  Normal = { fg = colors.text, bg = colors.background },
  NormalFloat = { fg = colors.text, bg = colors.hover },
  FloatBorder = { fg = ansi[9], bg = colors.hover },
  FloatTitle = { fg = colors.accent, bg = colors.hover, bold = true },
  WinSeparator = { fg = colors.border },
  SignColumn = { fg = colors.muted, bg = colors.background },
  LineNr = { fg = colors.muted },
  CursorLineNr = { fg = colors.accent, bold = true },
  Cursor = { fg = colors.background, bg = colors.accent },
  CursorLine = { bg = ansi[1] },
  CursorColumn = { link = "CursorLine" },
  ColorColumn = { link = "CursorLine" },
  Visual = { fg = colors.selected_text, bg = colors.selection },
  Search = { fg = colors.selected_text, bg = colors.selection, underline = true },
  CurSearch = { fg = colors.background, bg = colors.accent, bold = true },
  IncSearch = { link = "CurSearch" },
  MatchParen = { fg = colors.accent, bg = colors.selection, bold = true },
  NonText = { fg = colors.muted },
  Whitespace = { fg = colors.border },
  Folded = { fg = colors.muted, bg = colors.hover },
  FoldColumn = { link = "SignColumn" },
  StatusLine = { fg = colors.text, bg = colors.selection },
  StatusLineNC = { fg = colors.muted, bg = colors.surface },
  TabLine = { fg = colors.muted, bg = colors.hover },
  TabLineFill = { bg = colors.surface },
  TabLineSel = { fg = colors.accent, bg = colors.selection, bold = true },
  Pmenu = { fg = colors.text, bg = colors.hover },
  PmenuSel = { link = "Visual" },
  PmenuMatch = { fg = colors.accent, bold = true },
  PmenuMatchSel = { fg = colors.selected_text, bg = colors.selection, bold = true },
  PmenuSbar = { bg = colors.surface },
  PmenuThumb = { bg = colors.border },
  Directory = { fg = cyan, bold = true },
  Title = { fg = colors.accent, bold = true },
  ErrorMsg = { fg = bright_amber, bold = true },
  WarningMsg = { fg = lime, bold = true },
  MoreMsg = { fg = green, bold = true },

  Comment = { fg = colors.muted, italic = true },
  Constant = { fg = lime },
  String = { fg = ansi[14] },
  Character = { link = "String" },
  Number = { fg = bright_lime },
  Boolean = { link = "Number" },
  Float = { link = "Number" },
  Identifier = { fg = colors.text },
  Function = { fg = bright_cyan },
  Statement = { fg = bright_green, bold = true },
  Keyword = { link = "Statement" },
  Operator = { fg = colors.text },
  PreProc = { fg = teal },
  Type = { fg = ansi[6] },
  Special = { fg = cyan },
  Delimiter = { fg = ansi[8] },
  Underlined = { fg = cyan, underline = true },
  Error = { fg = amber },
  Todo = { fg = lime, bg = colors.selection, bold = true },

  DiffAdd = { bg = colors.selection },
  DiffChange = { bg = colors.hover },
  DiffDelete = { fg = amber, bg = colors.surface },
  DiffText = { fg = colors.selected_text, bg = colors.border, bold = true },
  Added = { fg = green },
  Changed = { fg = cyan },
  Removed = { fg = amber },

  ["@variable"] = { link = "Identifier" },
  ["@variable.builtin"] = { link = "Special" },
  ["@constant"] = { link = "Constant" },
  ["@string"] = { link = "String" },
  ["@function"] = { link = "Function" },
  ["@function.call"] = { link = "Function" },
  ["@function.method"] = { link = "Function" },
  ["@function.method.call"] = { link = "Function" },
  ["@constructor"] = { link = "Type" },
  ["@keyword"] = { link = "Keyword" },
  ["@type"] = { link = "Type" },
  ["@property"] = { fg = bright_teal },
  ["@punctuation"] = { link = "Delimiter" },
  ["@comment"] = { link = "Comment" },
  ["@markup.link.url"] = { link = "Underlined" },
  ["@diff.plus"] = { link = "Added" },
  ["@diff.minus"] = { link = "Removed" },
  ["@diff.delta"] = { link = "Changed" },

  LspReferenceText = { bg = colors.selection },
  LspReferenceRead = { link = "LspReferenceText" },
  LspReferenceWrite = { bg = colors.selection, underline = true },
  LspInlayHint = { fg = colors.muted, bg = colors.hover },
}

local diagnostic_colors = {
  Error = bright_amber,
  Warn = lime,
  Info = cyan,
  Hint = ansi[6],
  Ok = green,
}

for severity, color in pairs(diagnostic_colors) do
  highlights["Diagnostic" .. severity] = { fg = color }
  highlights["DiagnosticUnderline" .. severity] = { sp = color, undercurl = true }
end

for group, options in pairs(highlights) do
  vim.api.nvim_set_hl(0, group, options)
end

for index, color in ipairs(ansi) do
  vim.g["terminal_color_" .. (index - 1)] = color
end
