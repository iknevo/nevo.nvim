local util = require("nevo.util")

local M = {}

---@class nevo.SyntaxSpec: vim.api.keyset.highlight
---@field fg string

---@class nevo.Palette
---@field name string
---@field syntax table<string, nevo.SyntaxSpec> Syntax roles; palette.lua notes the TextMate scope behind each.
---@field terminal string[] 16 ANSI colors.
---@field [string] string UI colors.

---@class nevo.Colors: nevo.Palette
---@field bg_main string Editor background, or "NONE" when transparent.
---@field bg_float_main string
---@field bg_sidebar string
---@field bg_inactive string
---@field bg_statusline string
---@field blend fun(fg: string, alpha: number, bg?: string): string
---@field on fun(color: string): string Readable text color on top of `color`.

--- Build the color table for the given config. Unknown keys raise an error so a typo in a
--- group file fails loudly instead of silently clearing a highlight.
---@param opts nevo.Config
---@return nevo.Colors
function M.get(opts)
  local c = vim.deepcopy(require("nevo.palette"))

  opts.on_colors(c)

  local t = opts.transparent
  c.bg_main = t and "NONE" or c.bg
  c.bg_float_main = t and "NONE" or c.bg_float
  c.bg_sidebar = t and "NONE" or c.bg_dark
  c.bg_inactive = t and "NONE" or (opts.dim_inactive and c.bg_dark or c.bg)
  c.bg_statusline = t and "NONE" or c.statusbar_bg
  c.blend = function(fg, alpha, bg)
    return util.blend(fg, alpha, bg or c.bg)
  end
  c.on = function(color)
    return util.contrast(c.bg, color) >= util.contrast(c.fg_bright, color) and c.bg or c.fg_bright
  end

  -- shorthands for UI code that wants "the theme's string color" etc.
  local s = c.syntax
  c.comment = s.comment.fg
  c.keyword = s.keyword.fg
  c.string = s.string.fg
  c.number = s.number.fg
  c.constant = s.constant.fg
  c.func = s.func.fg
  c.builtin = s.func_builtin.fg
  c.type = s.type.fg
  c.class = s.class.fg
  c.variable = s.variable.fg
  c.tag = s.tag.fg
  c.decl = s.keyword_declaration.fg

  setmetatable(c.syntax, {
    __index = function(_, k)
      error(("nevo: unknown syntax role '%s'"):format(tostring(k)), 2)
    end,
  })
  return setmetatable(c, {
    __index = function(_, k)
      error(("nevo: unknown color '%s'"):format(tostring(k)), 2)
    end,
  })
end

return M
