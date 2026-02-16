local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    NeotestPassed       = { fg = c.green },
    NeotestRunning      = { fg = c.yellow },
    NeotestFailed       = { fg = c.error },
    NeotestSkipped      = { fg = c.comment },
    NeotestTest         = { fg = c.fg },
    NeotestNamespace    = { fg = c.structure },
    NeotestFile         = { fg = c.blue },
    NeotestDir          = { fg = c.directory },
    NeotestFocused      = { bold = true },
    NeotestIndent       = { fg = c.nontext },
    NeotestMarked       = { fg = c.orange, bold = true },
    NeotestTarget       = { fg = c.red },
    NeotestAdapterName  = { fg = c.purple, bold = true },
    NeotestBorder       = { fg = c.vert_split },
    NeotestExpandMarker = { fg = c.nontext },
    NeotestWinSelect    = { fg = c.keyword, bold = true },
    NeotestSummary      = { bg = c.bg_sidebar },
    NeotestUnknown      = { fg = c.comment },
  }
end

return M
