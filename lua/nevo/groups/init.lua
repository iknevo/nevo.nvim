local M = {}

M.core = { "editor", "syntax", "treesitter", "semantic_tokens", "diagnostics" }

-- plugin module name -> plugin it themes (only used for the `plugins` toggles)
M.plugins = {
  blink = "blink.cmp / blink.indent",
  snacks = "snacks.nvim",
  noice = "noice.nvim",
  gitsigns = "gitsigns.nvim",
  git_conflict = "git-conflict.nvim",
  which_key = "which-key.nvim",
  flash = "flash.nvim",
  trouble = "trouble.nvim",
  mini = "mini.icons / mini.hipatterns",
  render_markdown = "render-markdown.nvim",
  hydra = "hydra.nvim / multicursors.nvim",
  biscuits = "nvim-biscuits",
  lazy = "lazy.nvim",
  mason = "mason.nvim",
}

---@param c nevo.Colors
---@param opts nevo.Config
---@return table<string, vim.api.keyset.highlight|string>
function M.get(c, opts)
  local groups = {}

  local function add(mod)
    for name, spec in pairs(require(mod).get(c, opts)) do
      groups[name] = spec
    end
  end

  for _, name in ipairs(M.core) do
    add("nevo.groups." .. name)
  end

  local enabled = opts.plugins or {}
  for name in pairs(M.plugins) do
    local on = enabled[name]
    if on == nil then
      on = enabled.all ~= false
    end
    if on then
      add("nevo.groups.plugins." .. name)
    end
  end

  opts.on_highlights(groups, c)
  return groups
end

return M
