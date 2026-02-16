-- Semantic color resolution with background range arithmetic
-- Maps the original seoul256.vim's s:hi() index system to named colors

local palette = require("seoul256.palette")
local util = require("seoul256.util")

local M = {}

--- Resolve all semantic colors for the given configuration
---@param opts Seoul256Config
---@return table<string, string>
function M.resolve(opts)
  local p = palette.get(opts.srgb)
  local style = opts.style
  local is_light = style == "light"

  -- Background index for the active style
  local dark_bg = is_light and 237 or opts.background
  local light_bg = is_light and opts.light_background or 253

  -- Derived background indices (mirrors original vim logic exactly)
  local dark_bg_2 = dark_bg > 233 and (dark_bg - 2) or 16
  local light_bg_1 = math.min(light_bg + 1, 256)
  local light_bg_2 = math.min(light_bg + 2, 256)

  -- Foreground indices
  local dark_fg = 252
  local light_fg = 239

  -- Helper: pick dark or light value
  local function pick(dark, light)
    return is_light and light or dark
  end

  -- Helper: resolve palette index to hex, handling 256 as white
  local function hex(idx)
    if idx == nil then return "NONE" end
    if idx > 255 then idx = 231 end
    if idx == 256 then return p[255] or "#F1F1F1" end
    return p[idx] or "NONE"
  end

  -- The main color table
  local c = {
    none = "NONE",

    -- Core foreground/background
    fg       = hex(pick(dark_fg, light_fg)),
    bg       = hex(pick(dark_bg, light_bg)),

    -- Background variants (used by UI elements)
    bg_dark    = hex(pick(dark_bg - 1, light_bg + 1)),  -- ColorColumn, CursorLine, float
    bg_darker  = hex(pick(dark_bg_2, light_bg_2)),      -- VertSplit, Todo bg
    bg_gutter  = hex(pick(dark_bg + 1, light_bg - 2)),  -- LineNr, Folded, Pmenu bg
    bg_popup   = hex(pick(dark_bg + 1, light_bg - 2)),  -- Pmenu
    bg_float   = hex(pick(dark_bg - 1, light_bg - 1)),  -- NormalFloat, CursorLine
    bg_visual  = hex(pick(23, 152)),                     -- Visual
    bg_search  = hex(pick(24, 74)),                      -- Search
    bg_match   = hex(pick(dark_bg + 3, light_bg - 3)),   -- MatchParen
    bg_diff_add    = hex(pick(22, 151)),
    bg_diff_delete = hex(pick(95, 181)),
    bg_diff_change = hex(pick(dark_bg + 3, 189)),
    bg_diff_text   = hex(pick(52, 224)),

    -- Foreground variants
    fg_dark    = hex(pick(dark_fg - 2, light_fg + 2)),   -- slightly dimmer
    fg_gutter  = hex(pick(101, 101)),                     -- LineNr
    fg_comment = hex(pick(65, 65)),                       -- Comment

    -- Syntax colors
    comment    = hex(pick(65, 65)),
    string     = hex(pick(109, 30)),
    number     = hex(pick(222, 95)),
    boolean    = hex(pick(103, 168)),
    constant   = hex(pick(73, 23)),
    character  = hex(pick(174, 168)),
    delimiter  = hex(pick(137, 94)),
    statement  = hex(pick(108, 66)),
    conditional = hex(pick(110, 31)),
    loop       = hex(pick(68, 67)),                       -- Repeat
    func       = hex(pick(187, 58)),
    define     = hex(pick(173, 131)),
    preproc    = hex(pick(143, 58)),
    identifier = hex(pick(217, 96)),
    type       = hex(pick(179, 94)),
    operator   = hex(pick(186, 131)),
    keyword    = hex(pick(168, 168)),
    exception  = hex(pick(161, 161)),
    structure  = hex(pick(116, 23)),
    special    = hex(pick(216, 173)),
    todo_fg    = hex(pick(161, 125)),
    todo_bg    = hex(pick(dark_bg_2, light_bg_2)),
    underlined = hex(pick(181, 168)),
    directory  = hex(pick(187, 95)),
    title      = hex(pick(181, 88)),
    question   = hex(pick(179, 88)),
    warning    = hex(pick(179, 88)),
    nontext    = hex(pick(59, 145)),

    -- Diagnostics
    error      = hex(pick(161, 161)),
    warn       = hex(pick(179, 88)),
    info       = hex(pick(110, 31)),
    hint       = hex(pick(109, 109)),

    -- Error backgrounds
    error_bg   = hex(pick(52, 174)),
    error_fg   = hex(pick(dark_fg, light_bg_1)),

    -- Diff
    diff_add   = hex(pick(108, 65)),
    diff_delete = hex(pick(174, 131)),

    -- Git signs
    git_add    = hex(pick(108, 65)),
    git_change = hex(pick(68, 68)),
    git_delete = hex(pick(161, 161)),

    -- UI
    pmenu_fg     = hex(pick(dark_fg, light_fg)),
    pmenu_bg     = hex(pick(dark_bg + 1, light_bg - 2)),
    pmenu_sel_fg = hex(pick(dark_fg, dark_fg)),
    pmenu_sel_bg = hex(pick(95, 95)),
    pmenu_sbar   = hex(pick(65, 65)),
    pmenu_thumb  = hex(pick(23, 23)),

    search_fg     = hex(pick(dark_fg, 255)),
    incsearch_fg  = hex(pick(220, 220)),
    incsearch_bg  = hex(pick(dark_bg + 1, 238)),

    cursorline_nr = hex(pick(131, 131)),
    mode_msg      = hex(pick(173, 173)),
    more_msg      = hex(pick(173, 173)),
    sign_fg       = hex(pick(173, 173)),

    statusline_fg = hex(pick(95, 95)),
    statusline_bg = hex(pick(187, 187)),
    statusline_nc_fg = hex(pick(dark_bg + 2, light_bg - 2)),
    statusline_nc_bg = hex(pick(187, 238)),

    tabline_fill = hex(pick(dark_bg + 2, light_bg - 2)),
    tabline_sel_fg = hex(pick(187, 187)),
    tabline_sel_bg = hex(pick(23, 66)),
    tabline_fg = hex(pick(dark_bg + 12, light_bg - 12)),
    tabline_bg = hex(pick(dark_bg + 4, light_bg - 4)),

    wildmenu_fg = hex(pick(95, 95)),
    wildmenu_bg = hex(pick(184, 184)),

    folded_fg   = hex(pick(101, 101)),
    fold_column = hex(pick(144, 94)),

    vert_split  = hex(pick(dark_bg_2, light_bg - 3)),

    conceal_fg  = hex(pick(dark_fg + 2, light_fg - 2)),
    conceal_bg  = hex(pick(dark_bg - 1, light_bg + 2)),

    ignore_fg   = hex(pick(dark_bg + 3, light_bg - 3)),

    -- Spell
    spell_bad   = hex(pick(168, 125)),
    spell_cap   = hex(pick(110, 25)),
    spell_local = hex(pick(153, 31)),
    spell_rare  = hex(pick(218, 96)),

    -- Extra named colors for plugins
    green   = hex(pick(108, 65)),
    blue    = hex(pick(110, 31)),
    cyan    = hex(pick(109, 30)),
    magenta = hex(pick(168, 168)),
    orange  = hex(pick(173, 131)),
    yellow  = hex(pick(179, 94)),
    red     = hex(pick(161, 161)),
    purple  = hex(pick(103, 96)),

    -- Indent guides
    indent_odd  = hex(pick(dark_bg - 1, light_bg + 1)),
    indent_even = hex(pick(dark_bg + 1, light_bg - 1)),

    -- Ruby (language-specific from original)
    ruby_class = hex(pick(31, 31)),
    ruby_regexp = hex(pick(186, 101)),

    -- Transparent overrides
    bg_sidebar = hex(pick(dark_bg - 1, light_bg + 1)),
    bg_statusline = hex(pick(dark_bg + 1, light_bg - 2)),
  }

  -- Apply style overrides for sidebars
  if opts.styles.sidebars == "transparent" then
    c.bg_sidebar = "NONE"
  elseif opts.styles.sidebars == "normal" then
    c.bg_sidebar = c.bg
  end

  -- Apply style overrides for floats
  if opts.styles.floats == "transparent" then
    c.bg_float = "NONE"
  elseif opts.styles.floats == "normal" then
    c.bg_float = c.bg
  end

  -- Transparent mode
  if opts.transparent then
    c.bg = "NONE"
    c.bg_sidebar = "NONE"
    c.bg_float = "NONE"
  end

  -- Generate delta colors for plugins using blend
  if c.bg ~= "NONE" then
    c.bg_highlight = util.blend(c.fg, c.bg, 0.1)
    c.fg_dim = util.blend(c.fg, c.bg, 0.4)
  else
    c.bg_highlight = c.bg_dark
    c.fg_dim = c.nontext
  end

  -- User callback
  opts.on_colors(c)

  return c
end

return M
