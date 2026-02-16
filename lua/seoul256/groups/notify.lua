local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    NotifyERRORBorder = { fg = c.error },
    NotifyERRORIcon   = { fg = c.error },
    NotifyERRORTitle  = { fg = c.error },
    NotifyERRORBody   = { fg = c.fg },
    NotifyWARNBorder  = { fg = c.warn },
    NotifyWARNIcon    = { fg = c.warn },
    NotifyWARNTitle   = { fg = c.warn },
    NotifyWARNBody    = { fg = c.fg },
    NotifyINFOBorder  = { fg = c.info },
    NotifyINFOIcon    = { fg = c.info },
    NotifyINFOTitle   = { fg = c.info },
    NotifyINFOBody    = { fg = c.fg },
    NotifyDEBUGBorder = { fg = c.comment },
    NotifyDEBUGIcon   = { fg = c.comment },
    NotifyDEBUGTitle  = { fg = c.comment },
    NotifyDEBUGBody   = { fg = c.fg },
    NotifyTRACEBorder = { fg = c.purple },
    NotifyTRACEIcon   = { fg = c.purple },
    NotifyTRACETitle  = { fg = c.purple },
    NotifyTRACEBody   = { fg = c.fg },
    NotifyBackground  = { bg = c.bg },
  }
end

return M
