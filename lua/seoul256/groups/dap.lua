local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    DapBreakpoint                = { fg = c.error },
    DapBreakpointCondition       = { fg = c.yellow },
    DapBreakpointRejected        = { fg = c.comment },
    DapLogPoint                  = { fg = c.blue },
    DapStopped                   = { fg = c.green },
    DapStoppedLine               = { bg = c.bg_visual },
    DapUIScope                   = { fg = c.blue },
    DapUIType                    = { fg = c.type },
    DapUIValue                   = { fg = c.fg },
    DapUIModifiedValue           = { fg = c.orange, bold = true },
    DapUIDecoration              = { fg = c.blue },
    DapUIThread                  = { fg = c.green },
    DapUIStoppedThread           = { fg = c.keyword },
    DapUIFrameName               = { fg = c.fg },
    DapUISource                  = { fg = c.purple },
    DapUILineNumber              = { fg = c.fg_gutter },
    DapUIBreakpointsPath         = { fg = c.blue },
    DapUIBreakpointsInfo         = { fg = c.info },
    DapUIBreakpointsCurrentLine  = { fg = c.green, bold = true },
    DapUIBreakpointsLine         = { link = "DapUILineNumber" },
    DapUIBreakpointsDisabledLine = { fg = c.comment },
    DapUICurrentFrameName        = { link = "DapUIBreakpointsCurrentLine" },
    DapUIWatchesEmpty            = { fg = c.error },
    DapUIWatchesError            = { fg = c.error },
    DapUIWatchesValue            = { fg = c.green },
    DapUIPlayPause               = { fg = c.green },
    DapUIStop                    = { fg = c.error },
    DapUIRestart                 = { fg = c.green },
    DapUIStepOver                = { fg = c.blue },
    DapUIStepInto                = { fg = c.blue },
    DapUIStepBack                = { fg = c.blue },
    DapUIStepOut                 = { fg = c.blue },
  }
end

return M
