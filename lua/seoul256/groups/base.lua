local M = {}

---@param c table
---@param opts Seoul256Config
---@return table<string, table>
function M.get(c, opts)
  return {
    -- Core editor
    Normal       = { fg = c.fg, bg = c.bg },
    NormalNC     = opts.dim_inactive and { fg = c.fg, bg = c.bg_dark } or { link = "Normal" },
    NormalFloat  = { fg = c.fg, bg = c.bg_float },
    NormalSB     = { fg = c.fg, bg = c.bg_sidebar },
    FloatBorder  = { fg = c.vert_split, bg = c.bg_float },
    FloatTitle   = { fg = c.title, bg = c.bg_float, bold = true },

    -- Cursor
    Cursor       = { fg = c.bg, bg = c.fg },
    lCursor      = { link = "Cursor" },
    CursorIM     = { link = "Cursor" },
    CursorLine   = { bg = c.bg_float },
    CursorColumn = { bg = c.bg_float },
    CursorLineNr = { fg = c.cursorline_nr, bg = c.bg_float },

    -- Line numbers
    LineNr       = { fg = c.fg_gutter, bg = c.bg_gutter },
    SignColumn   = { fg = c.sign_fg, bg = c.bg },

    -- Visual
    Visual       = { bg = c.bg_visual },
    VisualNOS    = { bg = c.bg_visual },

    -- Search
    Search       = { fg = c.search_fg, bg = c.bg_search },
    IncSearch    = { fg = c.incsearch_fg, bg = c.incsearch_bg },
    CurSearch    = { link = "IncSearch" },
    Substitute   = { fg = c.incsearch_fg, bg = c.bg_search },

    -- Diff
    DiffAdd      = { bg = c.bg_diff_add },
    DiffChange   = { bg = c.bg_diff_change },
    DiffDelete   = { bg = c.bg_diff_delete },
    DiffText     = { bg = c.bg_diff_text },

    -- Popup menu
    Pmenu        = { fg = c.pmenu_fg, bg = c.pmenu_bg },
    PmenuSel     = { fg = c.pmenu_sel_fg, bg = c.pmenu_sel_bg },
    PmenuSbar    = { bg = c.pmenu_sbar },
    PmenuThumb   = { bg = c.pmenu_thumb },

    -- Tabs
    TabLine      = { fg = c.tabline_fg, bg = c.tabline_bg },
    TabLineFill  = { fg = c.tabline_fill },
    TabLineSel   = { fg = c.tabline_sel_fg, bg = c.tabline_sel_bg },

    -- Status line
    StatusLine   = { fg = c.statusline_fg, bg = c.statusline_bg },
    StatusLineNC = { fg = c.statusline_nc_fg, bg = c.statusline_nc_bg },

    -- Windows / splits
    VertSplit    = { fg = c.vert_split, bg = c.vert_split },
    WinSeparator = { fg = c.vert_split, bg = c.none },

    -- Folding
    Folded       = { fg = c.folded_fg, bg = c.bg_gutter },
    FoldColumn   = { fg = c.fold_column, bg = c.bg_gutter },

    -- Misc UI
    ColorColumn  = { bg = c.bg_dark },
    MatchParen   = { bg = c.bg_match, bold = true },
    ModeMsg      = { fg = c.mode_msg, bold = true },
    MsgArea      = { fg = c.fg },
    MoreMsg      = { fg = c.more_msg },
    NonText      = { fg = c.nontext },
    Question     = { fg = c.question },
    QuickFixLine = { bg = c.bg_visual, bold = true },
    SpecialKey   = { fg = c.nontext },
    Title        = { fg = c.title, bold = true },
    WarningMsg   = { fg = c.warning },
    WildMenu     = { fg = c.wildmenu_fg, bg = c.wildmenu_bg },
    Directory    = { fg = c.directory },
    Conceal      = { fg = c.conceal_fg, bg = c.conceal_bg },
    EndOfBuffer  = { fg = c.nontext },

    -- Spell
    SpellBad     = { sp = c.spell_bad, undercurl = true },
    SpellCap     = { sp = c.spell_cap, undercurl = true },
    SpellLocal   = { sp = c.spell_local, undercurl = true },
    SpellRare    = { sp = c.spell_rare, undercurl = true },

    -- Winbar
    WinBar       = { link = "StatusLine" },
    WinBarNC     = { link = "StatusLineNC" },
  }
end

return M
