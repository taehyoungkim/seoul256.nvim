local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    NoiceCmdline               = { fg = c.fg, bg = c.bg_float },
    NoiceCmdlineIcon           = { fg = c.keyword },
    NoiceCmdlineIconSearch     = { fg = c.orange },
    NoiceCmdlinePopup          = { fg = c.fg, bg = c.bg_float },
    NoiceCmdlinePopupBorder    = { fg = c.vert_split, bg = c.bg_float },
    NoiceCmdlinePopupTitle     = { fg = c.title, bold = true },
    NoiceConfirm               = { fg = c.fg, bg = c.bg_float },
    NoiceConfirmBorder         = { fg = c.vert_split, bg = c.bg_float },
    NoiceFormatConfirm         = { fg = c.info },
    NoiceFormatConfirmDefault  = { fg = c.keyword, bold = true },
    NoiceLspProgressClient     = { fg = c.blue },
    NoiceLspProgressSpinner    = { fg = c.green },
    NoiceLspProgressTitle      = { fg = c.fg },
    NoiceMini                  = { fg = c.fg, bg = c.bg_statusline },
    NoicePopup                 = { fg = c.fg, bg = c.bg_float },
    NoicePopupBorder           = { fg = c.vert_split, bg = c.bg_float },
    NoicePopupmenu             = { fg = c.fg, bg = c.bg_popup },
    NoicePopupmenuBorder       = { fg = c.vert_split, bg = c.bg_popup },
    NoicePopupmenuMatch        = { fg = c.keyword, bold = true },
    NoicePopupmenuSelected     = { bg = c.pmenu_sel_bg },
    NoiceScrollbar             = { bg = c.bg_highlight },
    NoiceScrollbarThumb        = { bg = c.fg_gutter },
    NoiceVirtualText           = { fg = c.comment },
  }
end

return M
