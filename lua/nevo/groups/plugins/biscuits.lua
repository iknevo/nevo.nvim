-- nvim-biscuits
local M = {}

---@param c nevo.Colors
function M.get(c)
  return {
    BiscuitColor = { fg = c.line_nr, italic = true },
  }
end

return M
