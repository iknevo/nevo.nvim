-- Built-in UI groups, translated from NEVO's VS Code workbench colors.
local M = {}

---@param c nevo.Colors
---@param opts nevo.Config
function M.get(c, opts)
  return {
    Normal = { fg = c.fg, bg = c.bg_main },
    NormalNC = { fg = c.fg, bg = c.bg_inactive },
    NormalFloat = { fg = c.fg, bg = c.bg_float_main },
    FloatBorder = { fg = c.border, bg = c.bg_float_main },
    FloatTitle = { fg = c.accent, bg = c.bg_float_main, bold = true },
    FloatFooter = { fg = c.fg_muted, bg = c.bg_float_main },
    MsgArea = { fg = c.fg },
    MsgSeparator = { fg = c.border, bg = c.bg_main },

    -- editorCursor / editor.lineHighlight
    Cursor = { fg = c.on(c.cursor), bg = c.cursor },
    lCursor = "Cursor",
    CursorIM = "Cursor",
    TermCursor = { fg = c.on(c.cursor), bg = c.cursor },
    CursorLine = { bg = c.bg_highlight },
    CursorColumn = { bg = c.bg_highlight },
    ColorColumn = { bg = c.blend(c.ruler, 0.5) },

    -- editorLineNumber / gutter
    LineNr = { fg = c.line_nr },
    LineNrAbove = "LineNr",
    LineNrBelow = "LineNr",
    CursorLineNr = { fg = c.line_nr_active, bold = true },
    SignColumn = { fg = c.line_nr, bg = c.bg_main },
    FoldColumn = { fg = c.line_nr, bg = c.bg_main },
    Folded = { fg = c.fg_muted, bg = opts.transparent and "NONE" or c.bg_section, italic = true },

    -- editorGroup.border / panel
    WinSeparator = { fg = c.border, bg = c.bg_main },
    VertSplit = "WinSeparator",
    EndOfBuffer = { fg = c.bg },
    NonText = { fg = c.ruler },
    Whitespace = { fg = c.whitespace },
    SpecialKey = { fg = c.indent_active },
    Conceal = { fg = c.fg_muted },

    -- editor.selection / find / bracket match
    Visual = { bg = c.bg_visual },
    VisualNOS = "Visual",
    Search = { bg = c.search },
    IncSearch = { fg = c.on(c.search_accent), bg = c.search_accent, bold = true },
    CurSearch = "IncSearch",
    Substitute = { fg = c.on(c.error), bg = c.error },
    MatchParen = { fg = c.bracket_fg, bg = c.bracket_bg, bold = true },
    QuickFixLine = { bg = c.bg_list_sel, bold = true },

    -- editorSuggestWidget
    Pmenu = { fg = c.fg_muted, bg = c.bg_float_main },
    PmenuSel = { fg = c.fg_bright, bg = c.bg_menu_sel },
    PmenuKind = { fg = c.builtin },
    PmenuKindSel = { fg = c.builtin, bg = c.bg_menu_sel },
    PmenuExtra = { fg = c.fg_desc },
    PmenuExtraSel = { fg = c.fg_desc, bg = c.bg_menu_sel },
    PmenuMatch = { fg = c.accent, bold = true },
    PmenuMatchSel = { fg = c.accent, bg = c.bg_menu_sel, bold = true },
    PmenuSbar = { bg = c.bg_float_main },
    PmenuThumb = { bg = c.scrollbar },
    PmenuBorder = "FloatBorder",
    WildMenu = "PmenuSel",

    -- statusBar / tabs / breadcrumbs
    StatusLine = { fg = c.statusbar, bg = c.bg_statusline },
    StatusLineNC = { fg = c.fg_muted, bg = c.bg_statusline },
    TabLine = { fg = c.fg_muted, bg = c.bg_sidebar },
    TabLineFill = { bg = c.bg_sidebar },
    TabLineSel = { fg = c.fg_active_tab, bg = c.bg_main, bold = true },
    WinBar = { fg = c.fg_muted, bg = c.bg_main },
    WinBarNC = { fg = c.line_nr, bg = c.bg_main },

    -- messages
    Title = { fg = c.accent, bold = true },
    Directory = { fg = c.func },
    Question = { fg = c.accent },
    MoreMsg = { fg = c.string },
    ModeMsg = { fg = c.fg_sidebar, bold = true },
    ErrorMsg = { fg = c.error },
    WarningMsg = { fg = c.warning },
    OkMsg = { fg = c.string },

    -- spelling
    SpellBad = { undercurl = true, sp = c.error },
    SpellCap = { undercurl = true, sp = c.warning },
    SpellLocal = { undercurl = true, sp = c.info },
    SpellRare = { undercurl = true, sp = c.hint },

    -- diffEditor / editorGutter
    DiffAdd = { bg = c.diff_add },
    DiffDelete = { fg = c.blend(c.error, 0.5), bg = c.diff_delete },
    DiffChange = { bg = c.blend(c.git_change, 0.1) },
    DiffText = { bg = c.blend(c.git_change, 0.25) },
    Added = { fg = c.git_add },
    Changed = { fg = c.git_change },
    Removed = { fg = c.git_delete },
    diffAdded = "Added",
    diffChanged = "Changed",
    diffRemoved = "Removed",
    diffFile = { fg = c.func },
    diffLine = { fg = c.line_nr },
    diffIndexLine = { fg = c.class },

    -- snippets (editor.snippetTabstopHighlight)
    SnippetTabstop = { bg = c.bg_snippet },
    SnippetTabstopActive = { bg = c.bg_snippet },

    -- :checkhealth
    healthError = { fg = c.error },
    healthSuccess = { fg = c.string },
    healthWarning = { fg = c.warning },
  }
end

return M
