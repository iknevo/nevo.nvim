-- Legacy Vim syntax groups (`:h group-name`). Treesitter and LSP groups build on these.
local M = {}

---@param c nevo.Colors
---@param opts nevo.Config
function M.get(c, opts)
  local s, st = c.syntax, opts.styles
  local function role(name, style)
    return vim.tbl_extend("force", {}, s[name], style or {})
  end

  return {
    Comment = role("comment", st.comments),
    SpecialComment = role("comment_doc", st.comments),

    Constant = role("constant"),
    String = role("string"),
    Character = role("string"),
    Number = role("number"),
    Float = "Number",
    Boolean = role("boolean"),

    Identifier = role("variable", st.variables),
    Function = role("func", st.functions),

    Statement = role("keyword", st.keywords),
    Conditional = role("keyword_conditional", st.keywords),
    Repeat = role("keyword_repeat", st.keywords),
    Exception = role("keyword_exception", st.keywords),
    Keyword = role("keyword", st.keywords),
    Operator = role("operator"),
    Label = role("label"),

    PreProc = role("keyword_import"),
    Include = role("keyword_import"),
    Define = role("keyword"),
    Macro = role("constant"),
    PreCondit = role("keyword"),

    Type = role("type"),
    StorageClass = role("keyword_modifier"),
    Structure = role("class"),
    Typedef = role("type_def"),

    Special = role("template_punct"),
    SpecialChar = role("string_escape"),
    Tag = role("tag"),
    Delimiter = role("punctuation"),
    Debug = role("variable_builtin"),

    Underlined = { fg = c.link, underline = true },
    Ignore = { fg = c.line_nr },
    Error = role("invalid"),
    Todo = { fg = c.on(c.warning), bg = c.warning, bold = true },

    Bold = { bold = true },
    Italic = { italic = true },
  }
end

return M
