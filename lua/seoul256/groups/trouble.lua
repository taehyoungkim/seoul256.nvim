local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    TroubleNormal    = { fg = c.fg, bg = c.bg_sidebar },
    TroubleText      = { fg = c.fg },
    TroubleCount     = { fg = c.keyword, bold = true },
    TroubleIndent    = { fg = c.fg_gutter },
    TroubleLocation  = { fg = c.fg_dim },
    TroublePreview   = { bg = c.bg_visual },
    TroubleSource    = { fg = c.fg_comment },
    TroubleFoldIcon  = { fg = c.fg_gutter },
    TroubleCode      = { fg = c.fg_comment },
    TroubleIconError = { fg = c.error },
    TroubleIconWarn  = { fg = c.warn },
    TroubleIconInfo  = { fg = c.info },
    TroubleIconHint  = { fg = c.hint },
    TroubleIconOther = { fg = c.fg_dim },
  }
end

return M
