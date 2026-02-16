local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    GitSignsAdd              = { fg = c.git_add, bg = c.bg_gutter },
    GitSignsChange           = { fg = c.git_change, bg = c.bg_gutter },
    GitSignsDelete           = { fg = c.git_delete, bg = c.bg_gutter },
    GitSignsCurrentLineBlame = { fg = c.fg_dim },
    GitSignsAddNr            = { fg = c.git_add, bg = c.bg_gutter },
    GitSignsChangeNr         = { fg = c.git_change, bg = c.bg_gutter },
    GitSignsDeleteNr         = { fg = c.git_delete, bg = c.bg_gutter },
    GitSignsAddLn            = { bg = c.bg_diff_add },
    GitSignsChangeLn         = { bg = c.bg_diff_change },
    GitSignsDeleteLn         = { bg = c.bg_diff_delete },
    GitSignsAddInline        = { bg = c.bg_diff_add },
    GitSignsChangeInline     = { bg = c.bg_diff_text },
    GitSignsDeleteInline     = { bg = c.bg_diff_delete },
  }
end

return M
