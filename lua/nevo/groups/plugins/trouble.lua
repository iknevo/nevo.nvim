-- trouble.nvim (panel.*)
local M = {}

---@param c nevo.Colors
function M.get(c)
  return {
    TroubleNormal = { fg = c.fg, bg = c.bg_sidebar },
    TroubleNormalNC = { fg = c.fg, bg = c.bg_sidebar },
    TroubleText = { fg = c.fg },
    TroubleCount = { fg = c.accent, bg = c.bg_statusbar_item },
    TroubleIndent = { fg = c.indent },
    TroublePos = { fg = c.line_nr },
    TroubleDirectory = { fg = c.func },
    TroubleFilename = { fg = c.variable }, -- peekViewResult.fileForeground
  }
end

return M
