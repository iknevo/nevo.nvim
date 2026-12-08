-- blink.cmp (editorSuggestWidget) and blink.indent (editorIndentGuide)
local M = {}

---@param c nevo.Colors
function M.get(c)
  local groups = {
    BlinkCmpMenu = "Pmenu",
    BlinkCmpMenuBorder = "FloatBorder",
    BlinkCmpMenuSelection = "PmenuSel",
    BlinkCmpScrollBarThumb = "PmenuThumb",
    BlinkCmpScrollBarGutter = "PmenuSbar",
    BlinkCmpLabel = { fg = c.fg },
    BlinkCmpLabelDeprecated = { fg = c.fg_muted, strikethrough = true },
    BlinkCmpLabelMatch = { fg = c.accent, bold = true }, -- editorSuggestWidget.highlightForeground
    BlinkCmpLabelDetail = { fg = c.fg_desc },
    BlinkCmpLabelDescription = { fg = c.fg_desc },
    BlinkCmpSource = { fg = c.line_nr },
    BlinkCmpGhostText = { fg = c.line_nr, italic = true },
    BlinkCmpDoc = "NormalFloat",
    BlinkCmpDocBorder = "FloatBorder",
    BlinkCmpDocSeparator = { fg = c.border },
    BlinkCmpDocCursorLine = "Visual",
    BlinkCmpSignatureHelp = "NormalFloat",
    BlinkCmpSignatureHelpBorder = "FloatBorder",
    BlinkCmpSignatureHelpActiveParameter = "LspSignatureActiveParameter",

    BlinkIndent = { fg = c.indent },
    BlinkIndentScope = { fg = c.indent_active },
  }

  -- completion kinds use the same color as the matching syntax
  local kinds = {
    Text = c.fg,
    Method = c.func,
    Function = c.func,
    Constructor = c.class,
    Field = c.variable,
    Variable = c.variable,
    Class = c.class,
    Interface = c.type,
    Module = c.variable,
    Property = c.variable,
    Unit = c.tag,
    Value = c.number,
    Enum = c.type,
    Keyword = c.keyword,
    Snippet = c.string,
    Color = c.constant,
    File = c.fg,
    Reference = c.class,
    Folder = c.func,
    EnumMember = c.variable,
    Constant = c.constant,
    Struct = c.class,
    Event = c.tag,
    Operator = c.keyword,
    TypeParameter = c.type,
  }
  groups.BlinkCmpKind = { fg = c.builtin }
  for kind, color in pairs(kinds) do
    groups["BlinkCmpKind" .. kind] = { fg = color }
  end

  return groups
end

return M
