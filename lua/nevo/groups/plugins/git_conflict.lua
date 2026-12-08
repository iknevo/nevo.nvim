-- git-conflict.nvim (merge.* content/header backgrounds)
local M = {}

---@param c nevo.Colors
function M.get(c)
  return {
    GitConflictCurrent = { bg = c.merge_current },
    GitConflictCurrentLabel = { bg = c.merge_current_header, bold = true },
    GitConflictIncoming = { bg = c.merge_incoming },
    GitConflictIncomingLabel = { bg = c.merge_incoming_header, bold = true },
    GitConflictAncestor = { bg = c.merge_common },
    GitConflictAncestorLabel = { bg = c.merge_common_header, bold = true },
  }
end

return M
