local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    WhichKey           = { fg = c.keyword },
    WhichKeyGroup      = { fg = c.blue },
    WhichKeyDesc       = { fg = c.fg },
    WhichKeySeparator  = { fg = c.fg_comment },
    WhichKeyFloat      = { bg = c.bg_float },
    WhichKeyBorder     = { fg = c.vert_split, bg = c.bg_float },
    WhichKeyValue      = { fg = c.fg_dim },
    WhichKeyTitle      = { fg = c.title, bold = true },
    WhichKeyIcon       = { fg = c.special },
    WhichKeyIconAzure  = { fg = c.info },
    WhichKeyIconBlue   = { fg = c.blue },
    WhichKeyIconCyan   = { fg = c.cyan },
    WhichKeyIconGreen  = { fg = c.green },
    WhichKeyIconGrey   = { fg = c.fg_dim },
    WhichKeyIconOrange = { fg = c.orange },
    WhichKeyIconPurple = { fg = c.purple },
    WhichKeyIconRed    = { fg = c.red },
    WhichKeyIconYellow = { fg = c.yellow },
  }
end

return M
