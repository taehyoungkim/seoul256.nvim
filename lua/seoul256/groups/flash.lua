local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    FlashBackdrop = { fg = c.fg_dim },
    FlashMatch    = { fg = c.search_fg, bg = c.bg_search },
    FlashCurrent  = { bg = c.bg_visual },
    FlashLabel    = { fg = c.bg, bg = c.keyword, bold = true },
    FlashCursor   = { link = "Cursor" },
  }
end

return M
