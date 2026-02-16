local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    LeapMatch    = { fg = c.keyword, bold = true, underline = true },
    LeapLabel    = { fg = c.bg, bg = c.keyword, bold = true },
    LeapBackdrop = { fg = c.fg_dim },
  }
end

return M
