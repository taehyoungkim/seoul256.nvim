local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    NeoTreeNormal            = { fg = c.fg, bg = c.bg_sidebar },
    NeoTreeNormalNC          = { fg = c.fg, bg = c.bg_sidebar },
    NeoTreeDimText           = { fg = c.fg_dim },
    NeoTreeFileName          = { fg = c.fg },
    NeoTreeGitAdded          = { fg = c.git_add },
    NeoTreeGitConflict       = { fg = c.orange },
    NeoTreeGitDeleted        = { fg = c.git_delete },
    NeoTreeGitIgnored        = { fg = c.fg_dim },
    NeoTreeGitModified       = { fg = c.git_change },
    NeoTreeGitUnstaged       = { fg = c.git_change },
    NeoTreeGitUntracked      = { fg = c.git_add },
    NeoTreeGitStaged         = { fg = c.git_add },
    NeoTreeIndentMarker      = { fg = c.fg_gutter },
    NeoTreeExpander          = { fg = c.fg_gutter },
    NeoTreeRootName          = { fg = c.title, bold = true },
    NeoTreeSymbolicLinkTarget = { fg = c.cyan },
    NeoTreeTitleBar          = { fg = c.title, bg = c.bg_float, bold = true },
    NeoTreeFloatBorder       = { fg = c.vert_split, bg = c.bg_float },
    NeoTreeWinSeparator      = { fg = c.vert_split, bg = c.bg_sidebar },
    NeoTreeDirectoryIcon     = { fg = c.directory },
    NeoTreeDirectoryName     = { fg = c.directory },
  }
end

return M
