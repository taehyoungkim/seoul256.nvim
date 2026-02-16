local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    TreesitterContext                 = { bg = c.bg_gutter },
    TreesitterContextLineNumber       = { fg = c.fg_gutter, bg = c.bg_gutter },
    TreesitterContextBottom           = { sp = c.vert_split, underline = true },
    TreesitterContextLineNumberBottom = { fg = c.fg_gutter, bg = c.bg_gutter, sp = c.vert_split, underline = true },
  }
end

return M
