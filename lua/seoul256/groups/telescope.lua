local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    TelescopeNormal         = { fg = c.fg, bg = c.bg_float },
    TelescopeBorder         = { fg = c.vert_split, bg = c.bg_float },
    TelescopeTitle          = { fg = c.title, bg = c.bg_float, bold = true },
    TelescopeSelection      = { bg = c.bg_visual },
    TelescopeSelectionCaret = { fg = c.keyword, bg = c.bg_visual },
    TelescopeMatching       = { fg = c.keyword, bold = true },
    TelescopePromptNormal   = { fg = c.fg, bg = c.bg_float },
    TelescopePromptBorder   = { fg = c.vert_split, bg = c.bg_float },
    TelescopePromptTitle    = { fg = c.title, bg = c.bg_float, bold = true },
    TelescopePreviewTitle   = { fg = c.title, bg = c.bg_float, bold = true },
    TelescopePromptPrefix   = { fg = c.keyword },
    TelescopeResultsTitle   = { fg = c.title, bg = c.bg_float, bold = true },
  }
end

return M
