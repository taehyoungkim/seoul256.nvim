local config = require("seoul256.config")
local colors_mod = require("seoul256.colors")
local util = require("seoul256.util")

local M = {}

-- Terminal color palette (16 ANSI colors)
local function set_terminal_colors(c)
  vim.g.terminal_color_0  = c.bg_darker
  vim.g.terminal_color_1  = c.red
  vim.g.terminal_color_2  = c.green
  vim.g.terminal_color_3  = c.yellow
  vim.g.terminal_color_4  = c.blue
  vim.g.terminal_color_5  = c.magenta
  vim.g.terminal_color_6  = c.cyan
  vim.g.terminal_color_7  = c.fg
  vim.g.terminal_color_8  = c.nontext
  vim.g.terminal_color_9  = c.error
  vim.g.terminal_color_10 = c.green
  vim.g.terminal_color_11 = c.orange
  vim.g.terminal_color_12 = c.blue
  vim.g.terminal_color_13 = c.keyword
  vim.g.terminal_color_14 = c.string
  vim.g.terminal_color_15 = c.fg
end

function M.apply()
  local opts = config.options

  -- Check cache
  if opts.cache then
    local key = config.cache_key()
    local cached = util.cache_read(key)
    if cached then
      -- Apply from cache
      vim.cmd("hi clear")
      if vim.fn.exists("syntax_on") == 1 then
        vim.cmd("syntax reset")
      end
      vim.o.termguicolors = true
      for name, hl in pairs(cached) do
        vim.api.nvim_set_hl(0, name, hl)
      end
      vim.g.colors_name = opts.style == "light" and "seoul256-light" or "seoul256"
      vim.o.background = opts.style
      -- Terminal colors need the color table
      if opts.terminal_colors then
        local c = colors_mod.resolve(opts)
        set_terminal_colors(c)
      end
      return
    end
  end

  -- Resolve colors
  local c = colors_mod.resolve(opts)

  -- Clear existing highlights
  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.termguicolors = true

  -- Collect all highlight groups
  local groups_mod = require("seoul256.groups")
  local highlights = groups_mod.load(c, opts)

  -- User callback for highlight overrides
  opts.on_highlights(highlights, c)

  -- Apply highlights
  for name, hl in pairs(highlights) do
    vim.api.nvim_set_hl(0, name, hl)
  end

  -- Set terminal colors
  if opts.terminal_colors then
    set_terminal_colors(c)
  end

  -- Set vim globals for compat
  vim.g.colors_name = opts.style == "light" and "seoul256-light" or "seoul256"
  vim.o.background = opts.style
  vim.g.seoul256_current_fg = c.fg
  vim.g.seoul256_current_bg = c.bg

  -- Write cache
  if opts.cache then
    local key = config.cache_key()
    util.cache_write(key, highlights)
  end
end

return M
