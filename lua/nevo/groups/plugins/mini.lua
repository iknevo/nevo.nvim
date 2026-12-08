-- mini.icons and mini.hipatterns
local M = {}

---@param c nevo.Colors
function M.get(c)
  return {
    -- icons follow NEVO's terminal palette
    MiniIconsAzure = { fg = c.terminal[13] },
    MiniIconsBlue = { fg = c.terminal[5] },
    MiniIconsCyan = { fg = c.terminal[7] },
    MiniIconsGreen = { fg = c.terminal[3] },
    MiniIconsGrey = { fg = c.fg_muted },
    MiniIconsOrange = { fg = c.decl },
    MiniIconsPurple = { fg = c.terminal[6] },
    MiniIconsRed = { fg = c.terminal[2] },
    MiniIconsYellow = { fg = c.terminal[4] },

    MiniHipatternsFixme = { fg = c.on(c.error), bg = c.error, bold = true },
    MiniHipatternsHack = { fg = c.on(c.warning), bg = c.warning, bold = true },
    MiniHipatternsTodo = { fg = c.on(c.accent), bg = c.accent, bold = true },
    MiniHipatternsNote = { fg = c.on(c.hint), bg = c.hint, bold = true },
  }
end

return M
