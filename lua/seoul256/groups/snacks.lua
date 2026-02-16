local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    SnacksDashboardHeader    = { fg = c.keyword },
    SnacksDashboardFooter    = { fg = c.comment, italic = true },
    SnacksDashboardDesc      = { fg = c.func },
    SnacksDashboardIcon      = { fg = c.blue },
    SnacksDashboardKey       = { fg = c.keyword, bold = true },
    SnacksDashboardFile      = { fg = c.fg },
    SnacksDashboardDir       = { fg = c.comment },
    SnacksDashboardSpecial   = { fg = c.special },
    SnacksDashboardTitle     = { fg = c.title, bold = true },
    SnacksNotifierError      = { fg = c.error },
    SnacksNotifierWarn       = { fg = c.warn },
    SnacksNotifierInfo       = { fg = c.info },
    SnacksNotifierDebug      = { fg = c.comment },
    SnacksNotifierTrace      = { fg = c.purple },
    SnacksNotifierIconError  = { fg = c.error },
    SnacksNotifierIconWarn   = { fg = c.warn },
    SnacksNotifierIconInfo   = { fg = c.info },
    SnacksNotifierIconDebug  = { fg = c.comment },
    SnacksNotifierIconTrace  = { fg = c.purple },
    SnacksIndent             = { fg = c.indent_odd, nocombine = true },
    SnacksIndentScope        = { fg = c.purple, nocombine = true },
  }
end

return M
