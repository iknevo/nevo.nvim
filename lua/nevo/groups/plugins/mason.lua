-- mason.nvim UI
local M = {}

---@param c nevo.Colors
function M.get(c)
  return {
    MasonNormal = "NormalFloat",
    MasonHeader = { fg = c.on(c.accent), bg = c.accent, bold = true },
    MasonHeaderSecondary = { fg = c.on(c.string), bg = c.string, bold = true },
    MasonHighlight = { fg = c.accent },
    MasonHighlightBlock = { fg = c.on(c.accent), bg = c.accent },
    MasonHighlightBlockBold = { fg = c.on(c.accent), bg = c.accent, bold = true },
    MasonHighlightSecondary = { fg = c.string },
    MasonHighlightBlockSecondary = { fg = c.on(c.string), bg = c.string },
    MasonHighlightBlockBoldSecondary = { fg = c.on(c.string), bg = c.string, bold = true },
    MasonMuted = { fg = c.fg_muted },
    MasonMutedBlock = { fg = c.fg_muted, bg = c.bg_statusbar_item },
    MasonMutedBlockBold = { fg = c.fg_muted, bg = c.bg_statusbar_item, bold = true },
    MasonError = { fg = c.error },
    MasonWarning = { fg = c.warning },
  }
end

return M
