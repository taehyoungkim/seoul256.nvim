local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  -- LSP completion/symbol kind highlights
  -- Used by nvim-cmp, telescope, etc. via "CmpItemKind*" and "LspKind*"
  local kinds = {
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

  local hl = {}
  for kind, color in pairs(kinds) do
    hl["LspKind" .. kind] = { fg = color }
  end

  return hl
end

return M
