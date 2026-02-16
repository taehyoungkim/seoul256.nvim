local M = {}

---@param hex string "#RRGGBB"
---@return number, number, number
function M.hex_to_rgb(hex)
  hex = hex:gsub("^#", "")
  return tonumber(hex:sub(1, 2), 16),
         tonumber(hex:sub(3, 4), 16),
         tonumber(hex:sub(5, 6), 16)
end

---@param r number
---@param g number
---@param b number
---@return string "#RRGGBB"
function M.rgb_to_hex(r, g, b)
  return string.format("#%02x%02x%02x",
    math.max(0, math.min(255, math.floor(r + 0.5))),
    math.max(0, math.min(255, math.floor(g + 0.5))),
    math.max(0, math.min(255, math.floor(b + 0.5))))
end

--- Blend two hex colors. factor=0 returns fg, factor=1 returns bg
---@param fg string
---@param bg string
---@param factor number 0..1
---@return string
function M.blend(fg, bg, factor)
  local r1, g1, b1 = M.hex_to_rgb(fg)
  local r2, g2, b2 = M.hex_to_rgb(bg)
  return M.rgb_to_hex(
    r1 + (r2 - r1) * factor,
    g1 + (g2 - g1) * factor,
    b1 + (b2 - b1) * factor)
end

---@param hex string
---@param amount number 0..1
---@param bg string
---@return string
function M.darken(hex, amount, bg)
  return M.blend(hex, bg or "#000000", amount)
end

---@param hex string
---@param amount number 0..1
---@param fg string
---@return string
function M.lighten(hex, amount, fg)
  return M.blend(hex, fg or "#ffffff", amount)
end

-- Cache system
local cache_dir = vim.fn.stdpath("cache") .. "/seoul256"

---@param key string
---@return string
local function cache_path(key)
  return cache_dir .. "/" .. key:gsub("[^%w%-]", "_") .. ".lua"
end

---@param key string
---@param data table
function M.cache_write(key, data)
  vim.fn.mkdir(cache_dir, "p")
  local path = cache_path(key)
  local lines = { "return {" }
  for name, hl in pairs(data) do
    local parts = {}
    for k, v in pairs(hl) do
      if type(v) == "string" then
        parts[#parts + 1] = string.format("[%q]=%q", k, v)
      elseif type(v) == "boolean" then
        parts[#parts + 1] = string.format("[%q]=%s", k, tostring(v))
      elseif type(v) == "number" then
        parts[#parts + 1] = string.format("[%q]=%s", k, v)
      end
    end
    lines[#lines + 1] = string.format("[%q]={%s},", name, table.concat(parts, ","))
  end
  lines[#lines + 1] = "}"
  local f = io.open(path, "w")
  if f then
    f:write(table.concat(lines, "\n"))
    f:close()
  end
end

---@param key string
---@return table|nil
function M.cache_read(key)
  local path = cache_path(key)
  local f = io.open(path, "r")
  if not f then return nil end
  f:close()
  local ok, data = pcall(dofile, path)
  if ok and type(data) == "table" then
    return data
  end
  return nil
end

---@param key string
function M.cache_clear(key)
  local path = cache_path(key)
  os.remove(path)
end

function M.cache_clear_all()
  vim.fn.delete(cache_dir, "rf")
end

return M
