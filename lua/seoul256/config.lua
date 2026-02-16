local M = {}

---@class Seoul256Config
M.defaults = {
  style = "dark",              -- "dark" or "light"
  background = 237,            -- dark: 233-239 (default 237)
  light_background = 253,      -- light: 252-256 (default 253)
  srgb = false,                -- true = standard xterm sRGB hex, false = seoul256 custom hex
  transparent = false,         -- disable bg for Normal, NormalFloat, etc.
  terminal_colors = true,      -- set terminal (ansi) colors
  dim_inactive = false,        -- dim inactive windows
  lualine_bold = false,        -- bold lualine section headers
  styles = {
    comments  = { italic = true },
    keywords  = {},
    functions = {},
    variables = {},
    sidebars  = "dark",        -- "dark", "transparent", "normal"
    floats    = "dark",        -- "dark", "transparent", "normal"
  },
  on_colors = function(_colors) end,
  on_highlights = function(_highlights, _colors) end,
  cache = true,
  plugins = {
    auto = true,               -- auto-detect loaded plugins
    all = false,               -- enable all plugin groups (overrides auto)
  },
}

---@type Seoul256Config
M.options = nil

---@param opts? table
---@return Seoul256Config
function M.setup(opts)
  opts = opts or {}

  M.options = vim.tbl_deep_extend("force", {}, M.defaults, opts)

  -- Validate style
  if M.options.style ~= "dark" and M.options.style ~= "light" then
    M.options.style = "dark"
  end

  -- Clamp background ranges
  M.options.background = math.max(233, math.min(239, M.options.background))
  M.options.light_background = math.max(252, math.min(256, M.options.light_background))

  -- Legacy vim global support: takes precedence
  local vbg = vim.g.seoul256_background
  if vbg then
    if vbg >= 233 and vbg <= 239 then
      M.options.background = vbg
      M.options.style = "dark"
    elseif vbg >= 252 and vbg <= 256 then
      M.options.light_background = vbg
      M.options.style = "light"
    end
  end

  -- Legacy srgb global
  if vim.g.seoul256_srgb ~= nil then
    M.options.srgb = vim.g.seoul256_srgb == 1
  end

  return M.options
end

--- Get the effective background index for the current style
---@return number
function M.bg_index()
  local opts = M.options or M.defaults
  if opts.style == "light" then
    return opts.light_background
  end
  return opts.background
end

--- Get a unique cache key for the current configuration
---@return string
function M.cache_key()
  local opts = M.options or M.defaults
  return string.format("%s-%d-%s-%s-%s",
    opts.style,
    M.bg_index(),
    opts.srgb and "srgb" or "custom",
    opts.transparent and "t" or "o",
    opts.dim_inactive and "d" or "n")
end

return M
