local M = {}

---@param c table
---@param opts Seoul256Config
---@return table<string, table>
function M.get(c, opts)
  return {
    Comment        = vim.tbl_extend("force", { fg = c.comment }, opts.styles.comments),
    String         = { fg = c.string },
    Character      = { fg = c.character },
    Number         = { fg = c.number },
    Float          = { fg = c.number },
    Boolean        = { fg = c.boolean },

    Constant       = { fg = c.constant },
    Identifier     = { fg = c.identifier },
    Function       = vim.tbl_extend("force", { fg = c.func }, opts.styles.functions),

    Statement      = { fg = c.statement },
    Conditional    = { fg = c.conditional },
    Repeat         = { fg = c.loop },
    Label          = { fg = c.conditional },
    Operator       = { fg = c.operator },
    Keyword        = vim.tbl_extend("force", { fg = c.keyword }, opts.styles.keywords),
    Exception      = { fg = c.exception },

    PreProc        = { fg = c.preproc },
    Include        = { fg = c.define },
    Define         = { fg = c.define },
    Macro          = { fg = c.define },
    PreCondit      = { fg = c.define },

    Type           = { fg = c.type },
    StorageClass   = { fg = c.type },
    Structure      = { fg = c.structure },
    Typedef        = { fg = c.type },

    Special        = { fg = c.special },
    SpecialChar    = { fg = c.special },
    SpecialComment = { fg = c.special },
    Tag            = { fg = c.keyword },
    Delimiter      = { fg = c.delimiter },
    Debug          = { fg = c.special },

    Underlined     = { fg = c.underlined, underline = true },
    Ignore         = { fg = c.ignore_fg },
    Error          = { fg = c.error_fg, bg = c.error_bg },
    Todo           = { fg = c.todo_fg, bg = c.todo_bg, bold = true },

    -- Diff (filetype)
    diffAdded      = { fg = c.diff_add },
    diffRemoved    = { fg = c.diff_delete },
    diffChanged    = { fg = c.git_change },
    diffOldFile    = { fg = c.diff_delete },
    diffNewFile    = { fg = c.diff_add },
    diffFile       = { fg = c.blue },
    diffLine       = { link = "Constant" },
    diffIndexLine  = { fg = c.purple },
  }
end

return M
