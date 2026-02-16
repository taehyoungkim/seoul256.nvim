local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    -- mini.animate
    MiniAnimateCursor      = { reverse = true, nocombine = true },
    MiniAnimateNormalFloat = { link = "NormalFloat" },

    -- mini.clue
    MiniClueBorder              = { fg = c.vert_split, bg = c.bg_float },
    MiniClueDescGroup           = { fg = c.blue, bold = true },
    MiniClueDescSingle          = { fg = c.fg },
    MiniClueNextKey              = { fg = c.keyword },
    MiniClueNextKeyWithPostkeys = { fg = c.error },
    MiniClueSeparator           = { fg = c.fg_comment },
    MiniClueTitle                = { fg = c.title, bg = c.bg_float, bold = true },

    -- mini.completion
    MiniCompletionActiveParameter = { underline = true },

    -- mini.cursorword
    MiniCursorword        = { bg = c.bg_highlight, underline = true },
    MiniCursorwordCurrent = { bg = c.bg_highlight, underline = true },

    -- mini.diff
    MiniDiffSignAdd     = { fg = c.git_add, bg = c.bg_gutter },
    MiniDiffSignChange  = { fg = c.git_change, bg = c.bg_gutter },
    MiniDiffSignDelete  = { fg = c.git_delete, bg = c.bg_gutter },
    MiniDiffOverAdd     = { bg = c.bg_diff_add },
    MiniDiffOverChange  = { bg = c.bg_diff_change },
    MiniDiffOverContext = { bg = c.bg_dark },
    MiniDiffOverDelete  = { bg = c.bg_diff_delete },

    -- mini.files
    MiniFilesBorder         = { fg = c.vert_split, bg = c.bg_float },
    MiniFilesBorderModified = { fg = c.warn, bg = c.bg_float },
    MiniFilesDirectory      = { fg = c.directory },
    MiniFilesFile           = { fg = c.fg },
    MiniFilesNormal         = { fg = c.fg, bg = c.bg_float },
    MiniFilesTitle          = { fg = c.title, bg = c.bg_float, bold = true },
    MiniFilesTitleFocused   = { fg = c.keyword, bg = c.bg_float, bold = true },

    -- mini.hipatterns
    MiniHipatternsFixme = { fg = c.bg, bg = c.error, bold = true },
    MiniHipatternsHack  = { fg = c.bg, bg = c.warn, bold = true },
    MiniHipatternsNote  = { fg = c.bg, bg = c.info, bold = true },
    MiniHipatternsTodo  = { fg = c.bg, bg = c.hint, bold = true },

    -- mini.icons
    MiniIconsAzure  = { fg = c.info },
    MiniIconsBlue   = { fg = c.blue },
    MiniIconsCyan   = { fg = c.cyan },
    MiniIconsGreen  = { fg = c.green },
    MiniIconsGrey   = { fg = c.fg_dim },
    MiniIconsOrange = { fg = c.orange },
    MiniIconsPurple = { fg = c.purple },
    MiniIconsRed    = { fg = c.red },
    MiniIconsYellow = { fg = c.yellow },

    -- mini.indentscope
    MiniIndentscopeSymbol = { fg = c.purple, nocombine = true },
    MiniIndentscopePrefix = { nocombine = true },

    -- mini.jump
    MiniJump = { fg = c.bg, bg = c.keyword },

    -- mini.jump2d
    MiniJump2dDim        = { fg = c.fg_dim },
    MiniJump2dSpot       = { fg = c.keyword, bold = true, nocombine = true },
    MiniJump2dSpotAhead  = { fg = c.hint, bg = c.bg_dark, nocombine = true },
    MiniJump2dSpotUnique = { fg = c.orange, bold = true, nocombine = true },

    -- mini.map
    MiniMapNormal      = { link = "NormalFloat" },
    MiniMapSymbolCount = { fg = c.purple },
    MiniMapSymbolLine  = { fg = c.keyword },
    MiniMapSymbolView  = { fg = c.fg_comment },

    -- mini.notify
    MiniNotifyBorder = { fg = c.vert_split, bg = c.bg_float },
    MiniNotifyNormal = { fg = c.fg, bg = c.bg_float },
    MiniNotifyTitle  = { fg = c.title, bold = true },

    -- mini.operators
    MiniOperatorsExchangeFrom = { bg = c.bg_search },

    -- mini.pick
    MiniPickBorder       = { fg = c.vert_split, bg = c.bg_float },
    MiniPickBorderBusy   = { fg = c.warn, bg = c.bg_float },
    MiniPickBorderText   = { fg = c.title, bg = c.bg_float, bold = true },
    MiniPickHeader       = { fg = c.blue },
    MiniPickIconDirectory = { fg = c.directory },
    MiniPickIconFile     = { fg = c.fg },
    MiniPickMatchCurrent = { bg = c.bg_visual },
    MiniPickMatchMarked  = { bg = c.bg_highlight },
    MiniPickMatchRanges  = { fg = c.keyword, bold = true },
    MiniPickNormal       = { fg = c.fg, bg = c.bg_float },
    MiniPickPreviewLine  = { bg = c.bg_visual },
    MiniPickPreviewRegion = { bg = c.bg_search },
    MiniPickPrompt       = { fg = c.keyword },

    -- mini.starter
    MiniStarterCurrent    = { nocombine = true },
    MiniStarterFooter     = { fg = c.fg_comment, italic = true },
    MiniStarterHeader     = { fg = c.keyword },
    MiniStarterInactive   = { fg = c.fg_comment },
    MiniStarterItem       = { fg = c.fg },
    MiniStarterItemBullet = { fg = c.fg_gutter },
    MiniStarterItemPrefix = { fg = c.orange },
    MiniStarterQuery      = { fg = c.keyword, bold = true },
    MiniStarterSection    = { fg = c.title, bold = true },

    -- mini.statusline
    MiniStatuslineDevinfo    = { fg = c.fg, bg = c.bg_statusline },
    MiniStatuslineFileinfo   = { fg = c.fg, bg = c.bg_statusline },
    MiniStatuslineFilename   = { fg = c.fg_dim, bg = c.bg_highlight },
    MiniStatuslineInactive   = { fg = c.fg_dim, bg = c.bg_statusline },
    MiniStatuslineModeCommand = { fg = c.bg, bg = c.yellow, bold = true },
    MiniStatuslineModeInsert  = { fg = c.bg, bg = c.green, bold = true },
    MiniStatuslineModeNormal  = { fg = c.bg, bg = c.blue, bold = true },
    MiniStatuslineModeOther   = { fg = c.bg, bg = c.cyan, bold = true },
    MiniStatuslineModeReplace = { fg = c.bg, bg = c.red, bold = true },
    MiniStatuslineModeVisual  = { fg = c.bg, bg = c.magenta, bold = true },

    -- mini.surround
    MiniSurround = { fg = c.bg, bg = c.orange },

    -- mini.tabline
    MiniTablineCurrent         = { fg = c.fg, bg = c.bg, bold = true },
    MiniTablineFill            = { bg = c.bg_darker },
    MiniTablineHidden          = { fg = c.fg_dim, bg = c.bg_statusline },
    MiniTablineModifiedCurrent = { fg = c.warn, bg = c.bg, bold = true },
    MiniTablineModifiedHidden  = { fg = c.warn, bg = c.bg_statusline },
    MiniTablineModifiedVisible = { fg = c.warn, bg = c.bg_dark },
    MiniTablineTabpagesection  = { fg = c.fg, bg = c.bg_statusline, bold = true },
    MiniTablineVisible         = { fg = c.fg, bg = c.bg_dark },

    -- mini.trailspace
    MiniTrailspace = { bg = c.error },
  }
end

return M
