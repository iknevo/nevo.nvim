-- noice.nvim: cmdline popup (quickInput), popups, mini view, LSP progress
local M = {}

---@param c nevo.Colors
function M.get(c)
  return {
    NoiceCmdline = { fg = c.fg },
    NoiceCmdlinePopup = "NormalFloat",
    NoiceCmdlinePopupBorder = { fg = c.border_panel }, -- panel.border
    NoiceCmdlinePopupTitle = { fg = c.accent, bold = true },
    NoiceCmdlineIcon = { fg = c.accent },
    NoiceCmdlinePopupBorderSearch = { fg = c.blend(c.warning, 0.6) },
    NoiceCmdlineIconSearch = { fg = c.warning },
    NoicePopup = "NormalFloat",
    NoicePopupBorder = "FloatBorder",
    NoicePopupmenu = "Pmenu",
    NoicePopupmenuBorder = "FloatBorder",
    NoicePopupmenuSelected = "PmenuSel",
    NoicePopupmenuMatch = "PmenuMatch",
    NoiceConfirm = "NormalFloat",
    NoiceConfirmBorder = { fg = c.border_panel },
    NoiceMini = { fg = c.fg_muted, bg = c.bg_float_main },
    NoiceLspProgressTitle = { fg = c.fg_muted },
    NoiceLspProgressClient = { fg = c.accent },
    NoiceLspProgressSpinner = { fg = c.accent },
    NoiceFormatProgressDone = { fg = c.on(c.accent), bg = c.accent },
    NoiceFormatProgressTodo = { fg = c.fg, bg = c.bg_section },
  }
end

return M
