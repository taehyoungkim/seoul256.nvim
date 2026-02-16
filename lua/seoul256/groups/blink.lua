local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  local kind_colors = {
    Array         = c.type,
    Boolean       = c.boolean,
    Class         = c.type,
    Color         = c.special,
    Constant      = c.constant,
    Constructor   = c.type,
    Enum          = c.type,
    EnumMember    = c.constant,
    Event         = c.keyword,
    Field         = c.func,
    File          = c.fg,
    Folder        = c.directory,
    Function      = c.func,
    Interface     = c.type,
    Key           = c.keyword,
    Keyword       = c.keyword,
    Method        = c.func,
    Module        = c.structure,
    Namespace     = c.structure,
    Null          = c.constant,
    Number        = c.number,
    Object        = c.type,
    Operator      = c.operator,
    Package       = c.structure,
    Property      = c.func,
    Reference     = c.constant,
    Snippet       = c.special,
    String        = c.string,
    Struct        = c.type,
    Text          = c.fg,
    TypeParameter = c.type,
    Unit          = c.constant,
    Value         = c.number,
    Variable      = c.fg,
  }

  local hl = {
    BlinkCmpMenu           = { fg = c.fg, bg = c.bg_popup },
    BlinkCmpMenuBorder     = { fg = c.vert_split, bg = c.bg_popup },
    BlinkCmpMenuSelection  = { bg = c.pmenu_sel_bg },
    BlinkCmpDoc            = { fg = c.fg, bg = c.bg_float },
    BlinkCmpDocBorder      = { fg = c.vert_split, bg = c.bg_float },
    BlinkCmpDocSeparator   = { fg = c.vert_split, bg = c.bg_float },
    BlinkCmpLabel          = { fg = c.fg },
    BlinkCmpLabelMatch     = { fg = c.keyword, bold = true },
    BlinkCmpLabelDeprecated = { fg = c.fg_dim, strikethrough = true },
    BlinkCmpKind           = { fg = c.special },
  }

  for kind, color in pairs(kind_colors) do
    hl["BlinkCmpKind" .. kind] = { fg = color }
  end

  return hl
end

return M
