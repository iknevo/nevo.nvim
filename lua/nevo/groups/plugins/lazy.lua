-- lazy.nvim UI
local M = {}

---@param c nevo.Colors
function M.get(c)
  return {
    LazyNormal = "NormalFloat",
    LazyH1 = { fg = c.on(c.accent), bg = c.accent, bold = true },
    LazyH2 = { fg = c.keyword, bold = true },
    LazyButton = { fg = c.fg_muted, bg = c.bg_statusbar_item },
    LazyButtonActive = { fg = c.fg_bright, bg = c.bg_list_focus, bold = true },
    LazySpecial = { fg = c.class },
    LazyProgressDone = { fg = c.accent, bold = true },
    LazyProgressTodo = { fg = c.indent },
    LazyReasonPlugin = { fg = c.tag },
    LazyReasonEvent = { fg = c.constant },
    LazyReasonCmd = { fg = c.string },
    LazyReasonKeys = { fg = c.func },
    LazyReasonFt = { fg = c.number },
    LazyReasonStart = { fg = c.fg },
    LazyReasonSource = { fg = c.class },
    LazyCommit = { fg = c.type },
    LazyCommitType = { fg = c.keyword },
    LazyDimmed = { fg = c.line_nr },
    LazyProp = { fg = c.line_nr },
    LazyValue = { fg = c.string },
  }
end

return M
