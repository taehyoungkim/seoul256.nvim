local M = {}

---@param c table
---@param opts Seoul256Config
---@return table<string, table>
function M.get(c, opts)
  return {
    -- Identifiers
    ["@variable"]                    = vim.tbl_extend("force", { fg = c.fg }, opts.styles.variables),
    ["@variable.builtin"]            = { fg = c.identifier },
    ["@variable.parameter"]          = { fg = c.identifier },
    ["@variable.parameter.builtin"]  = { fg = c.identifier },
    ["@variable.member"]             = { fg = c.func },

    -- Constants
    ["@constant"]                    = { fg = c.constant },
    ["@constant.builtin"]            = { fg = c.constant },
    ["@constant.macro"]              = { fg = c.define },

    -- Modules
    ["@module"]                      = { fg = c.structure },
    ["@module.builtin"]              = { fg = c.structure },

    -- Labels
    ["@label"]                       = { fg = c.conditional },

    -- Literals
    ["@string"]                      = { fg = c.string },
    ["@string.documentation"]        = { fg = c.comment },
    ["@string.escape"]               = { fg = c.special },
    ["@string.regexp"]               = { fg = c.special },
    ["@string.special"]              = { fg = c.special },
    ["@string.special.symbol"]       = { fg = c.constant },
    ["@string.special.url"]          = { fg = c.underlined, underline = true },
    ["@string.special.path"]         = { fg = c.string },

    ["@character"]                   = { fg = c.character },
    ["@character.special"]           = { fg = c.special },

    ["@boolean"]                     = { fg = c.boolean },
    ["@number"]                      = { fg = c.number },
    ["@number.float"]                = { fg = c.number },

    -- Types
    ["@type"]                        = { fg = c.type },
    ["@type.builtin"]                = { fg = c.type },
    ["@type.definition"]             = { fg = c.type },
    ["@type.qualifier"]              = { fg = c.keyword },

    ["@attribute"]                   = { fg = c.define },
    ["@attribute.builtin"]           = { fg = c.define },
    ["@property"]                    = { fg = c.func },

    -- Functions
    ["@function"]                    = vim.tbl_extend("force", { fg = c.func }, opts.styles.functions),
    ["@function.builtin"]            = { fg = c.func },
    ["@function.call"]               = { fg = c.func },
    ["@function.macro"]              = { fg = c.define },
    ["@function.method"]             = { fg = c.func },
    ["@function.method.call"]        = { fg = c.func },

    ["@constructor"]                 = { fg = c.type },

    -- Operators
    ["@operator"]                    = { fg = c.operator },

    -- Keywords
    ["@keyword"]                     = vim.tbl_extend("force", { fg = c.keyword }, opts.styles.keywords),
    ["@keyword.coroutine"]           = { fg = c.keyword },
    ["@keyword.function"]            = { fg = c.keyword },
    ["@keyword.operator"]            = { fg = c.operator },
    ["@keyword.import"]              = { fg = c.define },
    ["@keyword.type"]                = { fg = c.type },
    ["@keyword.modifier"]            = { fg = c.keyword },
    ["@keyword.repeat"]              = { fg = c.loop },
    ["@keyword.return"]              = { fg = c.keyword },
    ["@keyword.debug"]               = { fg = c.special },
    ["@keyword.exception"]           = { fg = c.exception },
    ["@keyword.conditional"]         = { fg = c.conditional },
    ["@keyword.conditional.ternary"] = { fg = c.operator },
    ["@keyword.directive"]           = { fg = c.preproc },
    ["@keyword.directive.define"]    = { fg = c.define },

    -- Punctuation
    ["@punctuation.delimiter"]       = { fg = c.delimiter },
    ["@punctuation.bracket"]         = { fg = c.delimiter },
    ["@punctuation.special"]         = { fg = c.special },

    -- Comments
    ["@comment"]                     = { link = "Comment" },
    ["@comment.documentation"]       = { link = "Comment" },
    ["@comment.error"]               = { fg = c.error },
    ["@comment.warning"]             = { fg = c.warning },
    ["@comment.todo"]                = { link = "Todo" },
    ["@comment.note"]                = { fg = c.info },

    -- Markup
    ["@markup"]                      = { fg = c.fg },
    ["@markup.strong"]               = { bold = true },
    ["@markup.italic"]               = { italic = true },
    ["@markup.strikethrough"]        = { strikethrough = true },
    ["@markup.underline"]            = { underline = true },
    ["@markup.heading"]              = { fg = c.title, bold = true },
    ["@markup.heading.1"]            = { fg = c.title, bold = true },
    ["@markup.heading.2"]            = { fg = c.title, bold = true },
    ["@markup.heading.3"]            = { fg = c.title },
    ["@markup.heading.4"]            = { fg = c.title },
    ["@markup.heading.5"]            = { fg = c.title },
    ["@markup.heading.6"]            = { fg = c.title },
    ["@markup.quote"]                = { fg = c.comment, italic = true },
    ["@markup.math"]                 = { fg = c.number },
    ["@markup.environment"]          = { fg = c.define },
    ["@markup.link"]                 = { fg = c.underlined, underline = true },
    ["@markup.link.label"]           = { fg = c.special },
    ["@markup.link.url"]             = { fg = c.underlined, underline = true },
    ["@markup.raw"]                  = { fg = c.string },
    ["@markup.raw.block"]            = { fg = c.string },
    ["@markup.list"]                 = { fg = c.delimiter },
    ["@markup.list.checked"]         = { fg = c.green },
    ["@markup.list.unchecked"]       = { fg = c.comment },

    -- Diff
    ["@diff.plus"]                   = { fg = c.diff_add },
    ["@diff.minus"]                  = { fg = c.diff_delete },
    ["@diff.delta"]                  = { fg = c.git_change },

    -- Tags (HTML/JSX)
    ["@tag"]                         = { fg = c.keyword },
    ["@tag.attribute"]               = { fg = c.func },
    ["@tag.delimiter"]               = { fg = c.delimiter },
    ["@tag.builtin"]                 = { fg = c.keyword },
  }
end

return M
