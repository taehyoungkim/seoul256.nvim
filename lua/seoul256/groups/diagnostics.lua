local util = require("seoul256.util")

local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  local bg = c.bg ~= "NONE" and c.bg or "#4B4B4B"
  local error_bg = util.blend(c.error, bg, 0.15)
  local warn_bg  = util.blend(c.warn, bg, 0.15)
  local info_bg  = util.blend(c.info, bg, 0.15)
  local hint_bg  = util.blend(c.hint, bg, 0.15)

  return {
    DiagnosticError            = { fg = c.error },
    DiagnosticWarn             = { fg = c.warn },
    DiagnosticInfo             = { fg = c.info },
    DiagnosticHint             = { fg = c.hint },
    DiagnosticOk               = { fg = c.green },

    DiagnosticVirtualTextError = { fg = c.error, bg = error_bg },
    DiagnosticVirtualTextWarn  = { fg = c.warn, bg = warn_bg },
    DiagnosticVirtualTextInfo  = { fg = c.info, bg = info_bg },
    DiagnosticVirtualTextHint  = { fg = c.hint, bg = hint_bg },
    DiagnosticVirtualTextOk    = { fg = c.green },

    DiagnosticUnderlineError   = { sp = c.error, undercurl = true },
    DiagnosticUnderlineWarn    = { sp = c.warn, undercurl = true },
    DiagnosticUnderlineInfo    = { sp = c.info, undercurl = true },
    DiagnosticUnderlineHint    = { sp = c.hint, undercurl = true },
    DiagnosticUnderlineOk      = { sp = c.green, undercurl = true },

    DiagnosticFloatingError    = { fg = c.error },
    DiagnosticFloatingWarn     = { fg = c.warn },
    DiagnosticFloatingInfo     = { fg = c.info },
    DiagnosticFloatingHint     = { fg = c.hint },
    DiagnosticFloatingOk       = { fg = c.green },

    DiagnosticSignError        = { fg = c.error },
    DiagnosticSignWarn         = { fg = c.warn },
    DiagnosticSignInfo         = { fg = c.info },
    DiagnosticSignHint         = { fg = c.hint },
    DiagnosticSignOk           = { fg = c.green },

    -- LSP references
    LspReferenceText           = { bg = c.bg_match },
    LspReferenceRead           = { bg = c.bg_match },
    LspReferenceWrite          = { bg = c.bg_match, bold = true },

    -- LSP signature
    LspSignatureActiveParameter = { bg = c.bg_visual },

    -- Inlay hints
    LspInlayHint               = { fg = c.comment, bg = c.bg_highlight },

    -- Code lens
    LspCodeLens                = { fg = c.comment },
    LspCodeLensSeparator       = { fg = c.nontext },

    -- Info window
    LspInfoBorder              = { link = "FloatBorder" },
  }
end

return M
