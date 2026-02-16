local config = require("seoul256.config")
local opts = vim.tbl_deep_extend("force", {}, config.options or config.defaults, { style = "light" })
local colors = require("seoul256.colors").resolve(opts)

local bold = opts.lualine_bold and "bold" or nil

local seoul256 = {}

seoul256.normal = {
  a = { bg = colors.statusline_bg, fg = colors.statusline_fg, gui = "bold" },
  b = { bg = colors.bg_gutter, fg = colors.fg },
  c = { bg = colors.bg_dark, fg = colors.fg_gutter },
}

seoul256.insert = {
  a = { bg = colors.green, fg = colors.bg, gui = "bold" },
  b = { bg = colors.bg_gutter, fg = colors.green },
}

seoul256.command = {
  a = { bg = colors.yellow, fg = colors.bg, gui = "bold" },
  b = { bg = colors.bg_gutter, fg = colors.yellow },
}

seoul256.visual = {
  a = { bg = colors.keyword, fg = colors.bg, gui = "bold" },
  b = { bg = colors.bg_gutter, fg = colors.keyword },
}

seoul256.replace = {
  a = { bg = colors.error, fg = colors.bg, gui = "bold" },
  b = { bg = colors.bg_gutter, fg = colors.error },
}

seoul256.terminal = {
  a = { bg = colors.green, fg = colors.bg, gui = "bold" },
  b = { bg = colors.bg_gutter, fg = colors.green },
}

seoul256.inactive = {
  a = { bg = colors.bg_dark, fg = colors.fg_gutter },
  b = { bg = colors.bg_dark, fg = colors.fg_gutter },
  c = { bg = colors.bg_dark, fg = colors.fg_gutter },
}

if bold then
  for _, mode in pairs(seoul256) do
    if mode.a then
      mode.a.gui = "bold"
    end
  end
end

return seoul256
