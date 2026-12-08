-- render-markdown.nvim: headings in the markup.heading teal, code on the peek background
local M = {}

---@param c nevo.Colors
function M.get(c)
  local groups = {
    RenderMarkdownCode = { bg = c.bg_peek },
    RenderMarkdownCodeInline = { fg = c.string, bg = c.bg_peek },
    RenderMarkdownCodeBorder = { bg = c.bg_peek },
    RenderMarkdownBullet = { fg = c.keyword },
    RenderMarkdownQuote = { fg = c.quote_border }, -- textBlockQuote.border
    RenderMarkdownDash = { fg = c.border },
    RenderMarkdownLink = { fg = c.func },
    RenderMarkdownChecked = { fg = c.string },
    RenderMarkdownUnchecked = { fg = c.fg_muted },
    RenderMarkdownTodo = { fg = c.accent },
    RenderMarkdownTableHead = { fg = c.keyword },
    RenderMarkdownTableRow = { fg = c.border },
    RenderMarkdownTableFill = "Conceal",
    RenderMarkdownSign = "SignColumn",
  }
  for i = 1, 6 do
    groups["RenderMarkdownH" .. i] = { fg = c.keyword, bold = true }
    groups["RenderMarkdownH" .. i .. "Bg"] = { fg = c.keyword, bg = c.blend(c.keyword, 0.14 - i * 0.015), bold = true }
  end
  return groups
end

return M
