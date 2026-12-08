# nevo.nvim

[![CI](https://github.com/iknevo/nevo.nvim/actions/workflows/ci.yml/badge.svg)](https://github.com/iknevo/nevo.nvim/actions/workflows/ci.yml)

The [NEVO](https://github.com/iknevo/vscode-theme) VS Code theme, ported to Neovim: a deep
teal-black background (`#021012`) with teal keywords, orange declarations, sand variables
and green strings. The colors are the ones VS Code actually renders, resolved through the
same TextMate rules VS Code uses, not eyeballed.

- Treesitter, LSP semantic tokens and legacy syntax groups
- Optional transparent background
- Integrations for common plugins (blink.cmp, snacks, noice, gitsigns, which-key, …)
- A lualine theme
- Terminal colors from NEVO's `terminal.ansi*` palette

Requires Neovim **0.10+** with `termguicolors` (set automatically).

## Installation

### lazy.nvim

```lua
{
  "iknevo/nevo.nvim",
  lazy = false,
  priority = 1000,
  opts = {},
  config = function(_, opts)
    require("nevo").setup(opts)
    vim.cmd.colorscheme("nevo")
  end,
}
```

### vim.pack (Neovim 0.12+)

```lua
vim.pack.add({ "https://github.com/iknevo/nevo.nvim" })
require("nevo").setup({})
vim.cmd.colorscheme("nevo")
```

### Other plugin managers

Install `iknevo/nevo.nvim`, then call `require("nevo").setup({...})` (optional) and
`:colorscheme nevo`.

## Usage

```vim
:colorscheme nevo
```

`setup()` is optional; call it before `:colorscheme` to change options. Full reference:
`:h nevo`.

## Configuration

Defaults:

```lua
require("nevo").setup({
  -- no background on the editor, floats, popup menus, sidebars and statusline
  transparent = false,

  -- set vim.g.terminal_color_0..15 from NEVO's terminal colors
  terminal_colors = true,

  -- darker background for inactive windows (ignored when transparent)
  dim_inactive = false,

  -- added on top of NEVO's own font styles,
  -- e.g. comments = { italic = false } or keywords = { bold = false }
  styles = {
    comments = {},
    keywords = {},
    functions = {},
    variables = {},
  },

  -- plugin integrations; `all = false` turns off every plugin not set to true
  plugins = { all = true },

  -- change colors before highlight groups are built
  on_colors = function(colors) end,

  -- change or add highlight groups
  on_highlights = function(highlights, colors) end,
})
```

### Overriding colors

`colors` holds the palette from `lua/nevo/palette.lua`. UI colors are flat keys (`bg`,
`fg`, `accent`, `border`, `bg_visual`, `error`, …). Syntax colors live in `colors.syntax`
as roles (`keyword`, `string`, `func`, `type`, `keyword_declaration`, …), each tied to one
TextMate scope.

```lua
require("nevo").setup({
  on_colors = function(c)
    c.border = "#6e6a86"               -- float borders
    c.syntax.comment.italic = false    -- one role's style
    c.syntax.string.fg = "#a3e635"     -- one role's color
  end,
})
```

Unknown keys raise an error, so typos don't fail silently.

### Overriding highlight groups

```lua
require("nevo").setup({
  on_highlights = function(hl, c)
    hl.CursorLineNr = { fg = c.cursor, bold = true }
    hl["@variable.member"] = { fg = c.syntax.property.fg }
    hl.FloatBorder = { fg = c.accent }
    hl.WinSeparator = "FloatBorder" -- a string makes a link
  end,
})
```

### Transparency

`transparent = true` removes the background from `Normal`, `NormalNC`, `NormalFloat`,
`FloatBorder`, `Pmenu`, `SignColumn`, `FoldColumn`, `Folded`, `StatusLine`, `TabLine` and
the plugin windows built on them (snacks picker, noice, which-key, trouble, blink menus,
lualine sections). No extra autocmds are needed.

## Lualine

```lua
require("lualine").setup({
  options = { theme = "nevo" }, -- or "auto"
})
```

Sections b/c go transparent when `transparent = true`.

## Plugin integrations

All on by default. Toggle them with `plugins = { <name> = false }`:

| Name | Plugin(s) |
|---|---|
| `blink` | blink.cmp, blink.indent |
| `snacks` | snacks.nvim (picker, notifier, dashboard, indent, input) |
| `noice` | noice.nvim |
| `gitsigns` | gitsigns.nvim |
| `git_conflict` | git-conflict.nvim |
| `which_key` | which-key.nvim |
| `flash` | flash.nvim |
| `trouble` | trouble.nvim |
| `mini` | mini.icons, mini.hipatterns |
| `render_markdown` | render-markdown.nvim |
| `hydra` | hydra.nvim, multicursors.nvim |
| `biscuits` | nvim-biscuits |
| `lazy` | lazy.nvim |
| `mason` | mason.nvim |

Plugins that only link to standard groups (todo-comments, grug-far, fidget, quicker, …)
pick up the theme automatically.

## How faithful is it?

- **Syntax.** The palette was built by running NEVO's token rules through a port of
  VS Code's TextMate theme resolver. It records what color VS Code gives a fixed set of
  scope stacks (e.g. `const` in TypeScript is `source.ts meta.var.expr.ts storage.type.ts`)
  as roles. Each role in `lua/nevo/palette.lua` names its scope stack. Treesitter captures
  point at those roles, which is how `const`/`let`/`function`
  end up orange while control-flow keywords stay teal and bold.
- **Query extensions.** nvim-treesitter puts `const`/`let`/`var` in plain `@keyword`,
  and Lua's `local` too. `queries/ecma` and `queries/lua` add `@keyword.declaration`,
  `@operator.arrow` and `@keyword.local` captures so they can be colored like VS Code.
  Other colorschemes fall back to the usual groups.
- **Semantic tokens.** NEVO doesn't turn on semantic highlighting in VS Code, so LSP
  tokens don't repaint variables, properties or parameters here either. Only type-ish
  tokens (classes, interfaces, namespaces, functions) are linked.
- **UI.** Workbench colors map onto Neovim groups (`editor.lineHighlightBackground` →
  `CursorLine`, `editorSuggestWidget.*` → `Pmenu*`, …). Neovim has no alpha, so
  translucent colors are blended over the background. When a color would end up too faint
  to read in a terminal (the selection, for example), its opacity is raised. Each palette
  value has a comment saying where it came from.

## Development

```
colors/nevo.lua            :colorscheme entry point
lua/nevo/
  init.lua                 setup() / load()
  config.lua               options
  colors.lua               palette + derived colors for the active config
  palette.lua              every color, with the VS Code key or scope it came from
  groups/                  editor, syntax, treesitter, semantic_tokens, diagnostics, plugins/
  lualine.lua              lualine theme builder
lua/lualine/themes/nevo.lua
queries/                   treesitter query extensions
doc/nevo.txt               :h nevo
tests/smoke.lua            headless checks
```

To change a color, edit `lua/nevo/palette.lua`; every highlight group reads from it.

The tests load the theme headlessly. They check that all links resolve, that key colors
match VS Code, and that key color pairs (text, comments, selection, cursor line, popup
selection, search, borders) are readable:

```sh
nvim --headless -u NONE --cmd "set rtp+=." -l tests/smoke.lua
```

Format with [StyLua](https://github.com/JohnnyMorganz/StyLua) (`stylua .`, config in
`stylua.toml`).

## Credits

Ported from [iknevo/vscode-theme](https://github.com/iknevo/vscode-theme).

## License

MIT
