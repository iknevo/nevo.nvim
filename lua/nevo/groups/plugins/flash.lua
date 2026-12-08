-- flash.nvim: labels use the cursor orange so they stand out like the caret
local M = {}

---@param c nevo.Colors
function M.get(c)
  return {
    FlashBackdrop = { fg = c.line_nr },
    FlashMatch = { fg = c.fg_bright, bg = c.bg_list_focus },
    FlashCurrent = { fg = c.on(c.string), bg = c.string, bold = true },
    FlashLabel = { fg = c.on(c.tag), bg = c.tag, bold = true },
    FlashPrompt = "NormalFloat",
  }
end

return M
