-- hydra.nvim (used by multicursors.nvim)
local M = {}

---@param c nevo.Colors
function M.get(c)
  return {
    HydraRed = { fg = c.error },
    HydraBlue = { fg = c.class },
    HydraAmaranth = { fg = c.terminal[6] },
    HydraTeal = { fg = c.accent },
    HydraPink = { fg = c.terminal[14] },
    HydraHint = "NormalFloat",
    HydraBorder = "FloatBorder",
    MultiCursor = { bg = c.bg_visual },
    MultiCursorMain = { fg = c.on(c.cursor), bg = c.cursor },
  }
end

return M
