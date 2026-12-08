-- NEVO palette, taken from the VS Code theme (themes/NEVO.json in iknevo/vscode-theme).
-- Neovim has no alpha, so translucent VS Code colors are pre-blended over `bg`. Comments
-- name the VS Code key each UI color came from, and the TextMate scope stack each syntax
-- role reproduces.

---@type nevo.Palette
return {
  name = "NEVO",
  -- base
  bg = "#021012", -- editor.background
  fg = "#b2cacd", -- editor.foreground
  bg_dark = "#020c0e", -- panel.background
  bg_float = "#021012", -- editorWidget.background
  bg_highlight = "#083a41", -- editor.lineHighlightBackground (#083d44ee)
  bg_visual = "#0c5862", -- editor.selectionBackground (#169fb144), opacity raised to 0.5
  bg_word = "#2f3128", -- editor.wordHighlightBackground (#e4b78133)
  bg_word_write = "#2a2b0e", -- editor.wordHighlightStrongBackground (#cc990033)
  search = "#103b30", -- editor.findRangeHighlightBackground (#49e9a633)
  search_accent = "#40bf6a", -- editor.findMatchBackground (#40bf6a11)
  bracket_bg = "#083b42", -- editorBracketMatch.background (#169fb122), opacity raised to 0.3
  bracket_fg = "#169fb1", -- editorBracketMatch.border
  bg_menu_sel = "#073238", -- editorSuggestWidget.selectedBackground (#0e667150), opacity raised to 0.4
  bg_list_sel = "#07353b", -- list.inactiveSelectionBackground
  bg_list_focus = "#00404d", -- list.focusBackground
  bg_section = "#083d44", -- sideBarSectionHeader.background
  bg_statusbar_item = "#062e32", -- statusBarItem.hoverBackground
  bg_peek = "#002124", -- peekViewEditor.background
  bg_snippet = "#06292d", -- editor.snippetTabstopHighlightBackground
  statusbar_bg = "#021012", -- statusBar.background
  -- foreground
  fg_sidebar = "#a5b5b5", -- sideBar.foreground
  fg_muted = "#87a7ab", -- tab.inactiveForeground
  fg_desc = "#929ea0", -- descriptionForeground
  fg_bright = "#ebfdff", -- list.activeSelectionForeground
  fg_active_tab = "#ffffff", -- tab.activeForeground
  statusbar = "#169fb1", -- statusBar.foreground
  -- editor chrome
  accent = "#40d4e7", -- tab.activeBorderTop
  line_nr = "#4e6b6e", -- editorLineNumber.foreground
  line_nr_active = "#169fb1", -- editorLineNumber.activeForeground
  cursor = "#ff5900", -- editorCursor.foreground
  indent = "#223b3f", -- editorIndentGuide.background1
  indent_active = "#3e6f74", -- editorIndentGuide.activeBackground1
  ruler = "#243f42", -- editorRuler.foreground
  whitespace = "#232f31", -- editorWhitespace.foreground (#ffffff21)
  border = "#2b393b", -- editorWidget.border (#a5b5b540)
  border_panel = "#0e6671", -- panel.border
  code_lens = "#507b95", -- editorCodeLens.foreground
  link = "#40d4e7", -- textLink.foreground
  quote_border = "#16a3b6", -- textBlockQuote.border
  scrollbar = "#273e41", -- scrollbarSlider.background (#6a90955b)
  -- diagnostics
  error = "#e34e1c", -- editorError.foreground
  warning = "#e69533", -- editorWarning.foreground
  info = "#40d4e7", -- editorInfo.foreground
  hint = "#49e9a6", -- editorHint.foreground
  -- git
  git_add = "#8ce99a", -- editorGutter.addedBackground
  git_change = "#e4b781", -- editorGutter.modifiedBackground
  git_delete = "#e34e1c", -- editorGutter.deletedBackground
  git_added = "#16b673", -- gitDecoration.addedResourceForeground
  git_modified = "#49e9a6", -- gitDecoration.modifiedResourceForeground
  git_untracked = "#40d4e7", -- gitDecoration.untrackedResourceForeground
  git_ignored = "#647e82", -- gitDecoration.ignoredResourceForeground
  git_conflict = "#e4b781", -- gitDecoration.conflictingResourceForeground
  diff_add = "#052921", -- diffEditor.insertedTextBackground (#16b67327)
  diff_delete = "#3c261a", -- diffEditor.removedTextBackground (#e6653341)
  merge_current = "#132e32", -- merge.currentContentBackground (#85f1ff22)
  merge_current_header = "#254c51", -- merge.currentHeaderBackground (#85f1ff44)
  merge_incoming = "#172130", -- merge.incomingContentBackground (#9d92f222)
  merge_incoming_header = "#2b334e", -- merge.incomingHeaderBackground (#9d92f244)
  merge_common = "#242821", -- merge.commonContentBackground (#ffc18022)
  merge_common_header = "#453f2f", -- merge.commonHeaderBackground (#ffc18044)

  -- syntax roles: the color and font style VS Code gives each scope stack
  syntax = {
    comment = { fg = "#5b858b", italic = true }, -- source.ts comment.line.double-slash.ts
    comment_doc = { fg = "#5b858b", italic = true }, -- source.ts comment.block.documentation.ts
    keyword = { fg = "#16a3b6", bold = true }, -- source.ts keyword.control.flow.ts
    keyword_conditional = { fg = "#16a3b6", bold = true }, -- source.ts keyword.control.conditional.ts
    keyword_repeat = { fg = "#16a3b6", bold = true }, -- source.ts keyword.control.loop.ts
    keyword_exception = { fg = "#16a3b6", bold = true }, -- source.ts keyword.control.trycatch.ts
    keyword_import = { fg = "#16a3b6", italic = true }, -- source.ts meta.import.ts keyword.control.import.ts
    keyword_declaration = { fg = "#ff5900" }, -- source.ts meta.var.expr.ts storage.type.ts
    keyword_function = { fg = "#ff5900" }, -- source.ts meta.function.ts storage.type.function.ts
    keyword_type = { fg = "#ff5900" }, -- source.ts meta.class.ts storage.type.class.ts
    keyword_modifier = { fg = "#16a3b6", italic = true }, -- source.ts meta.class.ts meta.field.declaration.ts storage.modifier.ts
    keyword_operator = { fg = "#16a3b6", bold = true }, -- source.ts new.expr.ts keyword.operator.new.ts
    operator = { fg = "#16a3b6", bold = true }, -- source.ts keyword.operator.assignment.ts
    operator_arrow = { fg = "#ff5900", bold = true }, -- source.ts meta.arrow.ts storage.type.function.arrow.ts
    variable = { fg = "#e4b781" }, -- source.ts variable.other.readwrite.ts
    variable_builtin = { fg = "#ff5900", italic = true }, -- source.ts variable.language.this.ts
    parameter = { fg = "#e4b781", bold = true }, -- source.ts meta.function.ts meta.parameters.ts variable.parameter.ts
    property = { fg = "#e4b781", italic = true }, -- source.ts variable.other.property.ts
    constant = { fg = "#d5971a" }, -- source.ts variable.other.constant.ts
    constant_property = { fg = "#d5971a" }, -- source.ts variable.other.constant.property.ts
    constant_builtin = { fg = "#7060eb" }, -- source.ts constant.language.null.ts
    enum_member = { fg = "#e4b781" }, -- source.ts meta.enum.declaration.ts variable.other.enummember.ts
    module = { fg = "#e4b781" }, -- source.ts meta.import.ts meta.block.ts variable.other.readwrite.alias.ts
    var_builtin = { fg = "#e4b781" }, -- source.ts support.variable.ts
    label = { fg = "#49d6e9" }, -- source.ts entity.name.label.ts
    string = { fg = "#49e9a6" }, -- source.ts string.quoted.double.ts
    string_escape = { fg = "#49ace9" }, -- source.ts string.quoted.double.ts constant.character.escape.ts
    regexp = { fg = "#49e9a6" }, -- source.ts string.regexp.ts
    template_punct = { fg = "#49ace9" }, -- source.ts string.template.ts meta.template.expression.ts punctuation.definition.template-expression.begin.ts
    number = { fg = "#7060eb" }, -- source.ts constant.numeric.decimal.ts
    boolean = { fg = "#7060eb" }, -- source.ts constant.language.boolean.true.ts
    func = { fg = "#40d4e7" }, -- source.ts meta.function.ts meta.definition.function.ts entity.name.function.ts
    func_call = { fg = "#40d4e7" }, -- source.ts meta.function-call.ts entity.name.function.ts
    func_builtin = { fg = "#49d6e9" }, -- source.ts meta.function-call.ts support.function.ts
    decorator = { fg = "#40d4e7" }, -- source.ts meta.decorator.ts punctuation.decorator.ts
    type = { fg = "#d67e5c" }, -- source.ts meta.type.annotation.ts entity.name.type.ts
    type_builtin = { fg = "#d67e5c", italic = true }, -- source.ts meta.type.annotation.ts support.type.primitive.ts
    type_def = { fg = "#d67e5c" }, -- source.ts meta.interface.ts entity.name.type.interface.ts
    class = { fg = "#49ace9" }, -- source.ts meta.class.ts entity.name.type.class.ts
    class_builtin = { fg = "#49ace9" }, -- source.ts support.class.ts
    namespace = { fg = "#d67e5c" }, -- source.ts entity.name.type.module.ts
    punctuation = { fg = "#b2cacd", bold = true }, -- source.ts punctuation.separator.comma.ts
    bracket = { fg = "#b2cacd" }, -- source.ts meta.brace.round.ts
    tag = { fg = "#ff5900" }, -- text.html.basic meta.tag.structure.div.start.html entity.name.tag.html
    tag_attribute = { fg = "#d5971a", italic = true }, -- text.html.basic meta.tag.structure.div.start.html meta.attribute.class.html entity.other.attribute-name.html
    tag_delimiter = { fg = "#5b858b" }, -- text.html.basic meta.tag.structure.div.start.html punctuation.definition.tag.begin.html
    tag_jsx = { fg = "#ff5900" }, -- source.tsx meta.tag.tsx entity.name.tag.tsx
    tag_component = { fg = "#49ace9" }, -- source.tsx meta.tag.tsx support.class.component.tsx
    tag_attribute_jsx = { fg = "#d5971a", italic = true }, -- source.tsx meta.tag.tsx meta.tag.attributes.tsx entity.other.attribute-name.tsx
    tag_delimiter_jsx = { fg = "#5b858b" }, -- source.tsx meta.tag.tsx punctuation.definition.tag.begin.tsx
    css_property = { fg = "#40d4e7" }, -- source.css meta.property-list.css meta.property-name.css support.type.property-name.css
    css_value = { fg = "#49e9a6" }, -- source.css meta.property-list.css meta.property-value.css support.constant.property-value.css
    css_class = { fg = "#d5971a", italic = true }, -- source.css meta.selector.css entity.other.attribute-name.class.css
    css_id = { fg = "#d67e5c", italic = true }, -- source.css meta.selector.css entity.other.attribute-name.id.css
    css_tag = { fg = "#ff5900" }, -- source.css meta.selector.css entity.name.tag.css
    css_pseudo = { fg = "#16a3b6", italic = true }, -- source.css meta.selector.css entity.other.attribute-name.pseudo-class.css
    css_variable = { fg = "#e4b781" }, -- source.css meta.property-list.css variable.css
    css_at_rule = { fg = "#16a3b6" }, -- source.css meta.at-rule.media.header.css keyword.control.at-rule.media.css
    json_key = { fg = "#e4b781" }, -- source.json meta.structure.dictionary.json string.json support.type.property-name.json
    yaml_key = { fg = "#ff5900" }, -- source.yaml entity.name.tag.yaml
    lua_keyword = { fg = "#16a3b6" }, -- source.lua keyword.control.lua
    lua_function = { fg = "#ff5900" }, -- source.lua meta.function.lua keyword.control.lua
    lua_local = { fg = "#16a3b6", italic = true }, -- source.lua keyword.local.lua
    lua_self = { fg = "#ff5900", italic = true }, -- source.lua variable.language.self.lua
    md_heading = { fg = "#16a3b6", bold = true }, -- text.html.markdown markup.heading.markdown heading.1.markdown entity.name.section.markdown
    md_heading_punct = { fg = "#5b858b", bold = true }, -- text.html.markdown markup.heading.markdown heading.1.markdown punctuation.definition.heading.markdown
    md_bold = { fg = "#b2cacd", bold = true }, -- text.html.markdown meta.paragraph.markdown markup.bold.markdown
    md_italic = { fg = "#b2cacd", italic = true }, -- text.html.markdown meta.paragraph.markdown markup.italic.markdown
    md_strike = { fg = "#b2cacd", strikethrough = true }, -- text.html.markdown meta.paragraph.markdown markup.strikethrough.markdown
    md_quote = { fg = "#d5971a", italic = true }, -- text.html.markdown markup.quote.markdown meta.paragraph.markdown
    md_code = { fg = "#49e9a6" }, -- text.html.markdown meta.paragraph.markdown markup.inline.raw.string.markdown
    md_code_block = { fg = "#e4b781" }, -- text.html.markdown markup.fenced_code.block.markdown
    md_link = { fg = "#40d4e7" }, -- text.html.markdown meta.paragraph.markdown meta.link.inline.markdown string.other.link.title.markdown
    md_url = { fg = "#49d6e9" }, -- text.html.markdown meta.paragraph.markdown meta.link.inline.markdown markup.underline.link.markdown
    md_list = { fg = "#b2cacd", bold = true }, -- text.html.markdown markup.list.unnumbered.markdown punctuation.definition.list.begin.markdown
    invalid = { fg = "#ff0000" }, -- source.ts invalid.illegal.ts
    diff_add = { fg = "#49e9a6" }, -- source.diff markup.inserted.diff
    diff_delete = { fg = "#ff5900" }, -- source.diff markup.deleted.diff
    diff_change = { fg = "#b2cacd" }, -- source.diff markup.changed.diff
  },

  -- terminal.ansi*
  terminal = {
    "#324a4d", -- 0 Black
    "#e66533", -- 1 Red
    "#49e9a6", -- 2 Green
    "#e4b781", -- 3 Yellow
    "#49ace9", -- 4 Blue
    "#df769b", -- 5 Magenta
    "#49d6e9", -- 6 Cyan
    "#b2cacd", -- 7 White
    "#47686c", -- 8 BrightBlack
    "#e97749", -- 9 BrightRed
    "#60ebb1", -- 10 BrightGreen
    "#e69533", -- 11 BrightYellow
    "#60b6eb", -- 12 BrightBlue
    "#e798b3", -- 13 BrightMagenta
    "#60dbeb", -- 14 BrightCyan
    "#c1d4d7", -- 15 BrightWhite
  },
}
