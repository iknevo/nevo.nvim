-- Builds the lualine theme. Mode colors come from NEVO's syntax roles; sections b/c follow statusBar.* and go transparent with the colorscheme.
local M = {}

function M.get()
  local opts = require("nevo.config").options
  local c = require("nevo.colors").get(opts)

  local bg_b = opts.transparent and "NONE" or c.bg_statusbar_item
  local bg_c = opts.transparent and "NONE" or c.statusbar_bg

  local function mode(color)
    return {
      a = { fg = c.on(color), bg = color, gui = "bold" },
      b = { fg = c.fg_sidebar, bg = bg_b },
      c = { fg = c.fg_muted, bg = bg_c },
    }
  end

  return {
    normal = mode(c.func),
    insert = mode(c.string),
    visual = mode(c.decl),
    replace = mode(c.error),
    command = mode(c.constant),
    terminal = mode(c.class),
    inactive = {
      a = { fg = c.line_nr, bg = bg_c, gui = "bold" },
      b = { fg = c.line_nr, bg = bg_c },
      c = { fg = c.line_nr, bg = bg_c },
    },
  }
end

return M
