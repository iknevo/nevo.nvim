-- which-key.nvim
local M = {}

---@param c nevo.Colors
function M.get(c)
  return {
    WhichKey = { fg = c.accent },
    WhichKeyGroup = { fg = c.class },
    WhichKeyDesc = { fg = c.fg },
    WhichKeySeparator = { fg = c.line_nr },
    WhichKeyValue = { fg = c.comment },
    WhichKeyNormal = "NormalFloat",
    WhichKeyBorder = "FloatBorder",
    WhichKeyTitle = { fg = c.accent, bold = true },
  }
end

return M
