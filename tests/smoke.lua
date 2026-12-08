-- Headless smoke test:
--   nvim --headless -u NONE --cmd "set rtp+=." -l tests/smoke.lua
local util = require("nevo.util")
local failures, warnings = 0, 0

local function check(desc, ok, detail)
  if not ok then
    failures = failures + 1
    print(("FAIL %s %s"):format(desc, detail or ""))
  end
end

local function hl(name)
  local h = vim.api.nvim_get_hl(0, { name = name, link = false })
  return h.fg and ("#%06x"):format(h.fg), h.bg and ("#%06x"):format(h.bg), h
end

local function expect(name, fg, bg)
  local gfg, gbg = hl(name)
  if fg then
    check(name .. ".fg", gfg == fg, ("want %s got %s"):format(fg, tostring(gfg)))
  end
  if bg ~= nil then
    check(name .. ".bg", gbg == (bg or nil), ("want %s got %s"):format(tostring(bg), tostring(gbg)))
  end
end

-- loads via :colorscheme, links resolve, key pairs are readable
do
  local v = "nevo"
  require("nevo").setup({})
  local ok, err = pcall(vim.cmd.colorscheme, v)
  check(v .. " loads", ok, err)
  if ok then
    check(v .. " colors_name", vim.g.colors_name == v, tostring(vim.g.colors_name))
    local _, groups = require("nevo").load()
    for name, spec in pairs(groups) do
      if type(spec) == "string" then
        check(v .. " link " .. name, vim.fn.hlexists(spec) == 1, "-> " .. spec)
      end
    end

    local _, bg = hl("Normal")
    local function readable(desc, a, b, min)
      local r = util.contrast(a, b)
      if r < min then
        warnings = warnings + 1
        print(("WARN %-16s %-28s %.2f < %.1f (%s on %s)"):format(v, desc, r, min, a, b))
      end
    end
    readable("Normal", (hl("Normal")), bg, 4.5)
    readable("Comment", (hl("Comment")), bg, 2.0)
    readable("LineNr", (hl("LineNr")), bg, 1.6)
    readable("Visual vs Normal", select(2, hl("Visual")), bg, 1.25)
    readable("Visual vs CursorLine", select(2, hl("Visual")), select(2, hl("CursorLine")), 1.15)
    readable("CursorLine", select(2, hl("CursorLine")), bg, 1.08)
    readable("PmenuSel vs Pmenu", select(2, hl("PmenuSel")), select(2, hl("Pmenu")), 1.25)
    readable("Search", select(2, hl("Search")), bg, 1.25)
    readable("FloatBorder", (hl("FloatBorder")), bg, 1.4)

    package.loaded["lualine.themes.nevo"] = nil
    local lok, theme = pcall(require, "lualine.themes.nevo")
    check("lualine theme", lok and theme.normal.a.bg == "#40d4e7", tostring(theme))
  end
end

-- VS Code colors
require("nevo").setup({})
vim.cmd.colorscheme("nevo")
expect("Normal", "#b2cacd", "#021012")
expect("Comment", "#5b858b")
expect("@variable", "#e4b781")
expect("@function", "#40d4e7")
expect("@keyword", "#16a3b6")
expect("@keyword.declaration", "#ff5900")
expect("@keyword.function", "#ff5900")
expect("@string", "#49e9a6")
expect("@number", "#7060eb")
expect("@type", "#d67e5c")
expect("@tag.tsx", "#49ace9")
expect("DiagnosticError", "#e34e1c")
expect("CursorLineNr", "#169fb1")
check("Comment italic", select(3, hl("Comment")).italic == true)
check("@keyword bold", select(3, hl("@keyword")).bold == true)
check("terminal_color_0", vim.g.terminal_color_0 == "#324a4d")
check("no semantic readonly", next(vim.api.nvim_get_hl(0, { name = "@lsp.typemod.variable.readonly" })) == nil)

-- unknown names must error
check("strict colors", not pcall(function()
  return require("nevo.colors").get(require("nevo.config").options).nope
end))

-- transparent
require("nevo").setup({ transparent = true })
vim.cmd.colorscheme("nevo")
expect("Normal", "#b2cacd", false)
expect("NormalFloat", nil, false)
expect("SignColumn", nil, false)
expect("Pmenu", nil, false)
expect("StatusLine", nil, false)

-- user hooks + plugin toggles
require("nevo").setup({
  styles = { comments = { italic = false } },
  on_colors = function(c)
    c.syntax.string.fg = "#123456"
  end,
  on_highlights = function(h)
    h.Function = { fg = "#abcdef" }
  end,
  plugins = { all = false, snacks = true },
})
vim.cmd.colorscheme("nevo")
expect("@string", "#123456")
expect("Function", "#abcdef")
check("styles override", select(3, hl("Comment")).italic == nil)
check("plugins.all=false", next(vim.api.nvim_get_hl(0, { name = "BlinkCmpMenu" })) == nil)
check("plugins.snacks=true", next(vim.api.nvim_get_hl(0, { name = "SnacksPickerMatch" })) ~= nil)

print(("%d failure(s), %d contrast warning(s)"):format(failures, warnings))
os.exit(failures == 0 and 0 or 1)
