local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    RainbowDelimiterRed    = { fg = c.red },
    RainbowDelimiterYellow = { fg = c.yellow },
    RainbowDelimiterBlue   = { fg = c.blue },
    RainbowDelimiterOrange = { fg = c.orange },
    RainbowDelimiterGreen  = { fg = c.green },
    RainbowDelimiterViolet = { fg = c.purple },
    RainbowDelimiterCyan   = { fg = c.cyan },
    TSRainbowRed           = { link = "RainbowDelimiterRed" },
    TSRainbowYellow        = { link = "RainbowDelimiterYellow" },
    TSRainbowBlue          = { link = "RainbowDelimiterBlue" },
    TSRainbowOrange        = { link = "RainbowDelimiterOrange" },
    TSRainbowGreen         = { link = "RainbowDelimiterGreen" },
    TSRainbowViolet        = { link = "RainbowDelimiterViolet" },
    TSRainbowCyan          = { link = "RainbowDelimiterCyan" },
  }
end

return M
