local M = {}

---@param opts? table
function M.setup(opts)
  require("seoul256.config").setup(opts)
end

---@param style? "dark"|"light"
function M.load(style)
  local config = require("seoul256.config")

  if not config.options then
    config.setup()
  end

  if style then
    config.options.style = style
  end

  -- Re-check vim globals at load time (may have changed since setup)
  local vbg = vim.g.seoul256_background
  if vbg then
    if vbg >= 233 and vbg <= 239 then
      config.options.background = vbg
      if not style then config.options.style = "dark" end
    elseif vbg >= 252 and vbg <= 256 then
      config.options.light_background = vbg
      if not style then config.options.style = "light" end
    end
  end

  if vim.g.seoul256_srgb ~= nil then
    config.options.srgb = vim.g.seoul256_srgb == 1
  end

  require("seoul256.theme").apply()
end

return M
