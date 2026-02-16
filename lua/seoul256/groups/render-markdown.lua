local util = require("seoul256.util")

local M = {}

---@param c table
---@param _opts Seoul256Config
---@return table<string, table>
function M.get(c, _opts)
  local bg = c.bg ~= "NONE" and c.bg or "#4B4B4B"

  return {
    RenderMarkdownH1       = { fg = c.keyword, bold = true },
    RenderMarkdownH1Bg     = { bg = util.blend(c.keyword, bg, 0.1) },
    RenderMarkdownH2       = { fg = c.orange, bold = true },
    RenderMarkdownH2Bg     = { bg = util.blend(c.orange, bg, 0.1) },
    RenderMarkdownH3       = { fg = c.yellow, bold = true },
    RenderMarkdownH3Bg     = { bg = util.blend(c.yellow, bg, 0.1) },
    RenderMarkdownH4       = { fg = c.green, bold = true },
    RenderMarkdownH4Bg     = { bg = util.blend(c.green, bg, 0.1) },
    RenderMarkdownH5       = { fg = c.blue, bold = true },
    RenderMarkdownH5Bg     = { bg = util.blend(c.blue, bg, 0.1) },
    RenderMarkdownH6       = { fg = c.purple, bold = true },
    RenderMarkdownH6Bg     = { bg = util.blend(c.purple, bg, 0.1) },
    RenderMarkdownBullet   = { fg = c.delimiter },
    RenderMarkdownChecked  = { fg = c.green },
    RenderMarkdownUnchecked = { fg = c.comment },
    RenderMarkdownCode     = { bg = c.bg_dark },
    RenderMarkdownCodeInline = { bg = c.bg_dark },
    RenderMarkdownDash     = { fg = c.nontext },
    RenderMarkdownLink     = { fg = c.underlined, underline = true },
    RenderMarkdownMath     = { fg = c.number },
    RenderMarkdownQuote    = { fg = c.comment, italic = true },
    RenderMarkdownSign     = { fg = c.special },
    RenderMarkdownTableHead = { fg = c.keyword, bold = true },
    RenderMarkdownTableRow = { fg = c.fg },
    RenderMarkdownTableFill = { fg = c.nontext },
  }
end

return M
