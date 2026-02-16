local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    IblIndent                    = { fg = c.indent_odd, nocombine = true },
    IblScope                     = { fg = c.purple, nocombine = true },
    IblWhitespace                = { fg = c.indent_even, nocombine = true },
    IndentBlanklineChar          = { fg = c.indent_odd, nocombine = true },
    IndentBlanklineContextChar   = { fg = c.purple, nocombine = true },
  }
end

return M
