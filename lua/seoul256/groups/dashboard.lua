local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    DashboardHeader           = { fg = c.keyword },
    DashboardCenter           = { fg = c.func },
    DashboardFooter           = { fg = c.comment, italic = true },
    DashboardShortCut         = { fg = c.orange },
    DashboardDesc             = { fg = c.func },
    DashboardKey              = { fg = c.keyword, bold = true },
    DashboardIcon             = { fg = c.blue },
    DashboardMruTitle         = { fg = c.title, bold = true },
    DashboardMruFile          = { fg = c.fg },
    DashboardProjectTitle     = { fg = c.title, bold = true },
    DashboardProjectTitleIcon = { fg = c.blue },
    DashboardProjectIcon      = { fg = c.orange },
    DashboardFiles            = { fg = c.fg },
  }
end

return M
