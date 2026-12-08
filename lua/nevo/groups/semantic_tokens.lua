-- LSP semantic tokens.
--
-- NEVO doesn't turn on `semanticHighlighting` in VS Code, so VS Code paints it with
-- TextMate scopes only. To match, tokens that treesitter already gets right (variables,
-- properties, parameters, enum members) are left empty so treesitter shows through, and
-- only the type-ish tokens are linked.
local M = {}

function M.get()
  return {
    ["@lsp.type.class"] = "@constructor",
    ["@lsp.type.interface"] = "@type.definition",
    ["@lsp.type.enum"] = "@type",
    ["@lsp.type.type"] = "@type",
    ["@lsp.type.typeParameter"] = "@type",
    ["@lsp.type.struct"] = "@constructor",
    ["@lsp.type.builtinType"] = "@type.builtin",
    ["@lsp.type.namespace"] = "@module",
    ["@lsp.type.function"] = "@function",
    ["@lsp.type.method"] = "@function.method",
    ["@lsp.type.decorator"] = "@attribute",
    ["@lsp.type.macro"] = "@constant.macro",
    ["@lsp.type.keyword"] = "@keyword",
    ["@lsp.type.selfKeyword"] = "@variable.builtin",
    ["@lsp.type.selfParameter"] = "@variable.builtin",
    ["@lsp.type.comment"] = {}, -- let treesitter (and todo-comments) win
    ["@lsp.type.variable"] = {},
    ["@lsp.type.property"] = {},
    ["@lsp.type.parameter"] = {},
    ["@lsp.type.enumMember"] = {},
    ["@lsp.mod.deprecated"] = { strikethrough = true },
  }
end

return M
