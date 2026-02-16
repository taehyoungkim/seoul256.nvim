local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    CopilotSuggestion  = { fg = c.comment },
    CopilotAnnotation   = { fg = c.comment },
  }
end

return M
