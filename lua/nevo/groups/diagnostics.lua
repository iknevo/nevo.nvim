-- Diagnostics and LSP UI (editorError/Warning/Info/Hint, wordHighlight, codeLens).
local M = {}

---@param c nevo.Colors
function M.get(c)
  local levels = { Error = c.error, Warn = c.warning, Info = c.info, Hint = c.hint, Ok = c.string }
  local groups = {
    DiagnosticUnnecessary = { fg = c.line_nr },
    DiagnosticDeprecated = { strikethrough = true, sp = c.fg_muted },

    LspReferenceText = { bg = c.bg_word }, -- editor.wordHighlightBackground
    LspReferenceRead = { bg = c.bg_word },
    LspReferenceWrite = { bg = c.bg_word_write }, -- editor.wordHighlightStrongBackground
    LspReferenceTarget = "LspReferenceText",
    LspInlayHint = { fg = c.code_lens, italic = true },
    LspCodeLens = { fg = c.code_lens }, -- editorCodeLens.foreground
    LspCodeLensSeparator = { fg = c.line_nr },
    LspSignatureActiveParameter = { fg = c.accent, bold = true, underline = true },
    LspInfoBorder = "FloatBorder",
  }

  for name, color in pairs(levels) do
    groups["Diagnostic" .. name] = { fg = color }
    groups["DiagnosticVirtualText" .. name] = { fg = color, bg = c.blend(color, 0.1) }
    groups["DiagnosticVirtualLines" .. name] = { fg = color }
    groups["DiagnosticUnderline" .. name] = { undercurl = true, sp = color }
    groups["DiagnosticFloating" .. name] = { fg = color }
    groups["DiagnosticSign" .. name] = { fg = color }
  end

  return groups
end

return M
