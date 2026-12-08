local config = require("nevo.config")

local M = {}

---@param opts? nevo.Config
function M.setup(opts)
  config.setup(opts)
end

--- Apply the colorscheme (what `:colorscheme nevo` runs).
---@param opts? nevo.Config
function M.load(opts)
  opts = config.extend(opts)

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  vim.o.termguicolors = true
  vim.o.background = "dark"

  local colors = require("nevo.colors").get(opts)
  local groups = require("nevo.groups").get(colors, opts)

  for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, type(spec) == "string" and { link = spec } or spec)
  end

  if opts.terminal_colors then
    for i, color in ipairs(colors.terminal) do
      vim.g["terminal_color_" .. (i - 1)] = color
    end
  end

  -- set last: hi clear resets it
  vim.g.colors_name = "nevo"

  return colors, groups
end

return M
