local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    NvimTreeNormal            = { fg = c.fg, bg = c.bg_sidebar },
    NvimTreeNormalNC          = { fg = c.fg, bg = c.bg_sidebar },
    NvimTreeFolderName        = { fg = c.directory },
    NvimTreeOpenedFolderName  = { fg = c.directory, bold = true },
    NvimTreeEmptyFolderName   = { fg = c.fg_dim },
    NvimTreeFolderIcon        = { fg = c.directory },
    NvimTreeRootFolder        = { fg = c.title, bold = true },
    NvimTreeSymlink           = { fg = c.cyan },
    NvimTreeGitNew            = { fg = c.git_add },
    NvimTreeGitDirty          = { fg = c.git_change },
    NvimTreeGitDeleted        = { fg = c.git_delete },
    NvimTreeGitMerge          = { fg = c.orange },
    NvimTreeGitRenamed        = { fg = c.git_change },
    NvimTreeGitStaged         = { fg = c.git_add },
    NvimTreeSpecialFile       = { fg = c.special, underline = true },
    NvimTreeIndentMarker      = { fg = c.fg_gutter },
    NvimTreeImageFile         = { fg = c.purple },
    NvimTreeWinSeparator      = { fg = c.vert_split, bg = c.bg_sidebar },
  }
end

return M
