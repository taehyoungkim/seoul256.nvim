local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    BufferLineIndicatorSelected = { fg = c.keyword },
    BufferLineFill              = { bg = c.bg_darker },
    BufferLineBufferSelected    = { bold = true },
    BufferLineBuffer            = { fg = c.fg_dim },
  }
end

return M
