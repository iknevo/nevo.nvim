-- gitsigns.nvim (editorGutter.*)
local M = {}

---@param c nevo.Colors
function M.get(c)
  return {
    GitSignsAdd = { fg = c.git_add },
    GitSignsChange = { fg = c.git_change },
    GitSignsDelete = { fg = c.git_delete },
    GitSignsChangedelete = { fg = c.git_change },
    GitSignsTopdelete = { fg = c.git_delete },
    GitSignsUntracked = { fg = c.git_untracked },
    GitSignsAddInline = { bg = c.blend(c.git_add, 0.25) },
    GitSignsChangeInline = { bg = c.blend(c.git_change, 0.25) },
    GitSignsDeleteInline = { bg = c.blend(c.git_delete, 0.25) },
    GitSignsAddPreview = "DiffAdd",
    GitSignsDeletePreview = "DiffDelete",
    GitSignsCurrentLineBlame = { fg = c.line_nr, italic = true },
  }
end

return M
