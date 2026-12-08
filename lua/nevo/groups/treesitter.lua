-- Treesitter captures. Each one points at a syntax role; the role's color is whatever VS Code
-- shows for the matching TextMate scopes in NEVO (each role in palette.lua names its
-- scope stack). Undefined sub-captures (e.g. @keyword.return) fall back to
-- their parent.
local M = {}

---@param c nevo.Colors
---@param opts nevo.Config
function M.get(c, opts)
  local s, st = c.syntax, opts.styles
  local function role(name, style)
    return vim.tbl_extend("force", {}, s[name], style or {})
  end

  return {
    -- identifiers
    ["@variable"] = role("variable", st.variables),
    ["@variable.builtin"] = role("variable_builtin"),
    ["@variable.parameter"] = role("parameter"),
    ["@variable.parameter.builtin"] = role("variable_builtin"),
    ["@variable.member"] = role("property"),
    ["@property"] = role("property"),
    ["@constant"] = role("constant"),
    ["@constant.builtin"] = role("constant_builtin"),
    ["@constant.macro"] = role("constant"),
    ["@module"] = role("module"),
    ["@module.builtin"] = role("var_builtin"),
    ["@label"] = role("label"),

    -- literals
    ["@string"] = role("string"),
    ["@string.documentation"] = role("comment_doc"),
    ["@string.regexp"] = role("regexp"),
    ["@string.escape"] = role("string_escape"),
    ["@string.special"] = role("string_escape"),
    ["@string.special.symbol"] = role("constant"),
    ["@string.special.url"] = role("md_url"),
    ["@string.special.path"] = role("string"),
    ["@character"] = role("string"),
    ["@character.special"] = role("string_escape"),
    ["@boolean"] = role("boolean"),
    ["@number"] = role("number"),
    ["@number.float"] = "@number",

    -- types
    ["@type"] = role("type"),
    ["@type.builtin"] = role("type_builtin"),
    ["@type.definition"] = role("type_def"),
    ["@attribute"] = role("decorator"),
    ["@attribute.builtin"] = role("decorator"),

    -- functions
    ["@function"] = role("func", st.functions),
    ["@function.call"] = role("func_call", st.functions),
    ["@function.method"] = role("func", st.functions),
    ["@function.method.call"] = role("func_call", st.functions),
    ["@function.builtin"] = role("func_builtin", st.functions),
    ["@function.macro"] = role("constant"),
    ["@constructor"] = role("class"),

    -- keywords
    ["@keyword"] = role("keyword", st.keywords),
    ["@keyword.coroutine"] = role("keyword", st.keywords),
    ["@keyword.conditional"] = role("keyword_conditional", st.keywords),
    ["@keyword.repeat"] = role("keyword_repeat", st.keywords),
    ["@keyword.exception"] = role("keyword_exception", st.keywords),
    ["@keyword.return"] = role("keyword", st.keywords),
    ["@keyword.import"] = role("keyword_import", st.keywords),
    ["@keyword.operator"] = role("keyword_operator", st.keywords),
    ["@keyword.modifier"] = role("keyword_modifier", st.keywords),
    ["@keyword.directive"] = role("keyword_import"),
    ["@keyword.function"] = role("keyword_function", st.keywords),
    ["@keyword.type"] = role("keyword_type", st.keywords),
    ["@keyword.declaration"] = role("keyword_declaration", st.keywords), -- const/let/var, see queries/ecma
    ["@operator"] = role("operator"),
    ["@operator.arrow"] = role("operator_arrow"), -- =>, see queries/ecma

    -- punctuation
    ["@punctuation.delimiter"] = role("punctuation"),
    ["@punctuation.bracket"] = role("bracket"),
    ["@punctuation.special"] = role("template_punct"),

    -- comments
    ["@comment"] = "Comment",
    ["@comment.documentation"] = "SpecialComment",
    ["@comment.error"] = { fg = c.error, bold = true },
    ["@comment.warning"] = { fg = c.warning, bold = true },
    ["@comment.todo"] = { fg = c.accent, bold = true },
    ["@comment.note"] = { fg = c.hint, bold = true },

    -- markup (markdown)
    ["@markup.heading"] = role("md_heading"),
    ["@markup.strong"] = role("md_bold"),
    ["@markup.italic"] = role("md_italic"),
    ["@markup.strikethrough"] = role("md_strike"),
    ["@markup.underline"] = { underline = true },
    ["@markup.quote"] = role("md_quote"),
    ["@markup.math"] = role("constant"),
    ["@markup.link"] = role("md_link"),
    ["@markup.link.label"] = role("md_link"),
    ["@markup.link.url"] = vim.tbl_extend("force", role("md_url"), { underline = true }),
    ["@markup.raw"] = role("md_code"),
    ["@markup.raw.block"] = role("md_code_block"),
    ["@markup.list"] = role("md_list"),
    ["@markup.list.checked"] = { fg = c.string },
    ["@markup.list.unchecked"] = { fg = c.fg_muted },

    ["@diff.plus"] = role("diff_add"),
    ["@diff.minus"] = role("diff_delete"),
    ["@diff.delta"] = role("diff_change"),

    -- tags: HTML/XML/Vue/Svelte
    ["@tag"] = role("tag"),
    ["@tag.builtin"] = role("tag"),
    ["@tag.attribute"] = role("tag_attribute"),
    ["@tag.delimiter"] = role("tag_delimiter"),
    -- JSX: @tag is only capitalized components, @tag.builtin is <div> & co
    ["@tag.javascript"] = role("tag_component"),
    ["@tag.tsx"] = role("tag_component"),
    ["@tag.builtin.javascript"] = role("tag_jsx"),
    ["@tag.builtin.tsx"] = role("tag_jsx"),
    ["@tag.attribute.javascript"] = role("tag_attribute_jsx"),
    ["@tag.attribute.tsx"] = role("tag_attribute_jsx"),
    ["@tag.delimiter.javascript"] = role("tag_delimiter_jsx"),
    ["@tag.delimiter.tsx"] = role("tag_delimiter_jsx"),

    -- css / scss
    ["@property.css"] = role("css_property"),
    ["@property.scss"] = role("css_property"),
    ["@string.css"] = role("css_value"),
    ["@string.scss"] = role("css_value"),
    ["@type.css"] = role("css_class"),
    ["@type.scss"] = role("css_class"),
    ["@constant.css"] = role("css_id"),
    ["@constant.scss"] = role("css_id"),
    ["@tag.css"] = role("css_tag"),
    ["@tag.scss"] = role("css_tag"),
    ["@tag.attribute.css"] = role("css_pseudo"),
    ["@variable.css"] = role("css_variable"),
    ["@variable.scss"] = role("css_variable"),
    ["@keyword.directive.css"] = role("css_at_rule"),
    ["@keyword.import.css"] = role("css_at_rule"),

    -- data files
    ["@property.json"] = role("json_key"),
    ["@property.jsonc"] = role("json_key"),
    ["@property.json5"] = role("json_key"),
    ["@property.yaml"] = role("yaml_key"),

    -- lua (VS Code's lua grammar is coarse: keyword.control for almost everything)
    ["@keyword.lua"] = role("lua_keyword", st.keywords),
    ["@keyword.conditional.lua"] = role("lua_keyword", st.keywords),
    ["@keyword.repeat.lua"] = role("lua_keyword", st.keywords),
    ["@keyword.return.lua"] = role("lua_keyword", st.keywords),
    ["@keyword.function.lua"] = role("lua_function", st.keywords),
    ["@keyword.local.lua"] = role("lua_local", st.keywords), -- see queries/lua
    ["@variable.builtin.lua"] = role("lua_self"),
    ["@constructor.lua"] = "@punctuation.bracket", -- table braces
  }
end

return M
