local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  return {
    LazyButton         = { fg = c.fg, bg = c.bg_gutter },
    LazyButtonActive   = { fg = c.bg, bg = c.keyword, bold = true },
    LazyComment        = { fg = c.comment },
    LazyCommit         = { fg = c.comment },
    LazyCommitIssue    = { fg = c.orange },
    LazyCommitScope    = { fg = c.comment, italic = true },
    LazyCommitType     = { fg = c.type },
    LazyDimmed         = { fg = c.comment },
    LazyDir            = { fg = c.directory },
    LazyH1             = { fg = c.bg, bg = c.keyword, bold = true },
    LazyH2             = { fg = c.title, bold = true },
    LazyLocal          = { fg = c.orange },
    LazyNoCond         = { fg = c.error },
    LazyNormal         = { fg = c.fg, bg = c.bg_sidebar },
    LazyProgressDone   = { fg = c.keyword },
    LazyProgressTodo   = { fg = c.nontext },
    LazyProp           = { fg = c.comment },
    LazyReasonCmd      = { fg = c.keyword },
    LazyReasonEvent    = { fg = c.orange },
    LazyReasonFt       = { fg = c.type },
    LazyReasonImport   = { fg = c.fg },
    LazyReasonKeys     = { fg = c.green },
    LazyReasonPlugin   = { fg = c.blue },
    LazyReasonRequire  = { fg = c.define },
    LazyReasonRuntime  = { fg = c.purple },
    LazyReasonSource   = { fg = c.comment },
    LazyReasonStart    = { fg = c.green },
    LazySpecial        = { fg = c.special },
    LazyTaskError      = { fg = c.error },
    LazyTaskOutput     = { fg = c.fg },
    LazyUrl            = { fg = c.underlined, underline = true },
    LazyValue          = { fg = c.string },
  }
end

return M
