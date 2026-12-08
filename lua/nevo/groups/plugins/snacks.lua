-- snacks.nvim: picker (quickOpen/list), notifier, dashboard, indent, input
local M = {}

---@param c nevo.Colors
function M.get(c)
  return {
    SnacksNormal = "NormalFloat",
    SnacksWinBar = "Title",
    SnacksBackdrop = { bg = "#000000" },

    -- picker
    SnacksPickerBorder = "FloatBorder",
    SnacksPickerTitle = { fg = c.accent, bold = true },
    SnacksPickerFooter = { fg = c.fg_muted },
    SnacksPickerPrompt = { fg = c.tag },
    SnacksPickerMatch = { fg = c.accent, bold = true }, -- list.highlightForeground
    SnacksPickerCursorLine = { bg = c.bg_highlight },
    SnacksPickerListCursorLine = { bg = c.bg_menu_sel },
    SnacksPickerPreviewCursorLine = { bg = c.bg_highlight },
    SnacksPickerSelected = { fg = c.tag },
    SnacksPickerUnselected = { fg = c.line_nr },
    SnacksPickerTotals = { fg = c.line_nr },
    SnacksPickerDir = { fg = c.fg_muted },
    SnacksPickerFile = { fg = c.fg },
    SnacksPickerDirectory = { fg = c.func },
    SnacksPickerPathHidden = { fg = c.line_nr },
    SnacksPickerPathIgnored = { fg = c.git_ignored },
    SnacksPickerTree = { fg = c.indent },
    SnacksPickerRow = { fg = c.line_nr },
    SnacksPickerCol = { fg = c.line_nr },
    SnacksPickerComment = "Comment",
    SnacksPickerIdx = { fg = c.number },
    SnacksPickerKeymapRhs = { fg = c.fg_muted },
    SnacksPickerGitStatusAdded = { fg = c.git_added }, -- gitDecoration.*
    SnacksPickerGitStatusModified = { fg = c.git_modified },
    SnacksPickerGitStatusDeleted = { fg = c.git_delete },
    SnacksPickerGitStatusUntracked = { fg = c.git_untracked },
    SnacksPickerGitStatusIgnored = { fg = c.git_ignored },
    SnacksPickerGitStatusUnmerged = { fg = c.git_conflict },
    SnacksPickerGitStatusStaged = { fg = c.git_added },

    -- indent
    SnacksIndent = { fg = c.indent },
    SnacksIndentScope = { fg = c.indent_active },

    -- input
    SnacksInputBorder = { fg = c.border_panel },
    SnacksInputTitle = { fg = c.accent, bold = true },
    SnacksInputIcon = { fg = c.accent },

    -- notifier (notifications.*)
    SnacksNotifierInfo = { fg = c.info },
    SnacksNotifierWarn = { fg = c.warning },
    SnacksNotifierError = { fg = c.error },
    SnacksNotifierDebug = { fg = c.fg_muted },
    SnacksNotifierTrace = { fg = c.number },
    SnacksNotifierIconInfo = { fg = c.info },
    SnacksNotifierIconWarn = { fg = c.warning },
    SnacksNotifierIconError = { fg = c.error },
    SnacksNotifierIconDebug = { fg = c.fg_muted },
    SnacksNotifierIconTrace = { fg = c.number },
    SnacksNotifierTitleInfo = { fg = c.info, bold = true },
    SnacksNotifierTitleWarn = { fg = c.warning, bold = true },
    SnacksNotifierTitleError = { fg = c.error, bold = true },
    SnacksNotifierTitleDebug = { fg = c.fg_muted, bold = true },
    SnacksNotifierTitleTrace = { fg = c.number, bold = true },
    SnacksNotifierBorderInfo = { fg = c.blend(c.info, 0.5) },
    SnacksNotifierBorderWarn = { fg = c.blend(c.warning, 0.5) },
    SnacksNotifierBorderError = { fg = c.blend(c.error, 0.5) },
    SnacksNotifierBorderDebug = { fg = c.border },
    SnacksNotifierBorderTrace = { fg = c.blend(c.number, 0.5) },

    -- dashboard
    SnacksDashboardHeader = { fg = c.accent },
    SnacksDashboardKey = { fg = c.tag },
    SnacksDashboardDesc = { fg = c.fg },
    SnacksDashboardIcon = { fg = c.func },
    SnacksDashboardFooter = { fg = c.fg_muted },
    SnacksDashboardSpecial = { fg = c.string },
    SnacksDashboardDir = { fg = c.line_nr },
    SnacksDashboardFile = { fg = c.fg },
    SnacksDashboardTitle = { fg = c.keyword, bold = true },
  }
end

return M
