local M = {}

---@class nevo.Styles
---@field comments? vim.api.keyset.highlight
---@field keywords? vim.api.keyset.highlight
---@field functions? vim.api.keyset.highlight
---@field variables? vim.api.keyset.highlight

---@class nevo.Config
---@field transparent? boolean Strip backgrounds from editor, floats, sidebars and statusline.
---@field terminal_colors? boolean Set vim.g.terminal_color_0..15.
---@field dim_inactive? boolean Darker background for inactive windows (ignored when transparent).
---@field styles? nevo.Styles Added on top of the theme's own font styles.
---@field plugins? table<string, boolean> Per-plugin toggles; `all = false` disables every plugin not listed as true.
---@field on_colors? fun(colors: nevo.Colors)
---@field on_highlights? fun(hl: table<string, vim.api.keyset.highlight|string>, colors: nevo.Colors)
M.defaults = {
  transparent = false,
  terminal_colors = true,
  dim_inactive = false,
  styles = {
    comments = {},
    keywords = {},
    functions = {},
    variables = {},
  },
  plugins = { all = true },
  on_colors = function(_) end,
  on_highlights = function(_, _) end,
}

---@type nevo.Config
M.options = vim.deepcopy(M.defaults)

---@param opts? nevo.Config
function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts or {})
end

---@param opts? nevo.Config
---@return nevo.Config
function M.extend(opts)
  return opts and vim.tbl_deep_extend("force", M.options, opts) or M.options
end

return M
