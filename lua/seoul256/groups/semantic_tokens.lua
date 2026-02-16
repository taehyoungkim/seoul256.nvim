local M = {}

---@param c table
---@param opts Seoul256Config
---@return table<string, table>
function M.get(c, opts)
  return {
    -- LSP semantic token types
    ["@lsp.type.boolean"]                    = { link = "@boolean" },
    ["@lsp.type.builtinType"]                = { link = "@type.builtin" },
    ["@lsp.type.comment"]                    = { link = "@comment" },
    ["@lsp.type.decorator"]                  = { link = "@attribute" },
    ["@lsp.type.deriveHelper"]               = { link = "@attribute" },
    ["@lsp.type.enum"]                       = { link = "@type" },
    ["@lsp.type.enumMember"]                 = { fg = c.constant },
    ["@lsp.type.escapeSequence"]             = { link = "@string.escape" },
    ["@lsp.type.formatSpecifier"]            = { link = "@markup.list" },
    ["@lsp.type.function"]                   = { link = "@function" },
    ["@lsp.type.generic"]                    = { link = "@variable" },
    ["@lsp.type.interface"]                  = { fg = c.type },
    ["@lsp.type.keyword"]                    = { link = "@keyword" },
    ["@lsp.type.lifetime"]                   = { link = "@keyword.modifier" },
    ["@lsp.type.macro"]                      = { link = "@function.macro" },
    ["@lsp.type.method"]                     = { link = "@function.method" },
    ["@lsp.type.namespace"]                  = { link = "@module" },
    ["@lsp.type.number"]                     = { link = "@number" },
    ["@lsp.type.operator"]                   = { link = "@operator" },
    ["@lsp.type.parameter"]                  = { link = "@variable.parameter" },
    ["@lsp.type.property"]                   = { link = "@property" },
    ["@lsp.type.selfKeyword"]               = { link = "@variable.builtin" },
    ["@lsp.type.selfTypeKeyword"]           = { link = "@variable.builtin" },
    ["@lsp.type.string"]                     = { link = "@string" },
    ["@lsp.type.struct"]                     = { link = "@type" },
    ["@lsp.type.type"]                       = { link = "@type" },
    ["@lsp.type.typeAlias"]                  = { link = "@type.definition" },
    ["@lsp.type.typeParameter"]              = { fg = c.type },
    ["@lsp.type.unresolvedReference"]        = { sp = c.error, undercurl = true },
    ["@lsp.type.variable"]                   = {},  -- defer to treesitter

    -- Type modifiers
    ["@lsp.typemod.class.defaultLibrary"]     = { link = "@type.builtin" },
    ["@lsp.typemod.enum.defaultLibrary"]      = { link = "@type.builtin" },
    ["@lsp.typemod.enumMember.defaultLibrary"] = { fg = c.constant },
    ["@lsp.typemod.function.defaultLibrary"]  = { link = "@function.builtin" },
    ["@lsp.typemod.keyword.async"]            = { link = "@keyword.coroutine" },
    ["@lsp.typemod.keyword.injected"]         = { link = "@keyword" },
    ["@lsp.typemod.macro.defaultLibrary"]     = { link = "@function.builtin" },
    ["@lsp.typemod.method.defaultLibrary"]    = { link = "@function.builtin" },
    ["@lsp.typemod.operator.injected"]        = { link = "@operator" },
    ["@lsp.typemod.string.injected"]          = { link = "@string" },
    ["@lsp.typemod.struct.defaultLibrary"]    = { link = "@type.builtin" },
    ["@lsp.typemod.type.defaultLibrary"]      = { link = "@type.builtin" },
    ["@lsp.typemod.typeAlias.defaultLibrary"] = { link = "@type.builtin" },
    ["@lsp.typemod.variable.callable"]        = { link = "@function" },
    ["@lsp.typemod.variable.defaultLibrary"]  = { link = "@variable.builtin" },
    ["@lsp.typemod.variable.injected"]        = { link = "@variable" },
    ["@lsp.typemod.variable.static"]          = { fg = c.constant },
  }
end

return M
