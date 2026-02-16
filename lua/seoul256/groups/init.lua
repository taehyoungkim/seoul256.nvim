local M = {}

-- Core groups always loaded
local core_groups = {
  "base",
  "syntax",
  "treesitter",
  "semantic_tokens",
  "diagnostics",
  "kinds",
}

-- Plugin groups: module name -> detection function
local plugin_groups = {
  telescope              = { "telescope.nvim" },
  ["neo-tree"]           = { "neo-tree.nvim" },
  ["nvim-tree"]          = { "nvim-tree.lua" },
  gitsigns               = { "gitsigns.nvim" },
  ["which-key"]          = { "which-key.nvim" },
  bufferline             = { "bufferline.nvim" },
  cmp                    = { "nvim-cmp" },
  blink                  = { "blink.cmp" },
  trouble                = { "trouble.nvim" },
  flash                  = { "flash.nvim" },
  leap                   = { "leap.nvim" },
  ["indent-blankline"]   = { "indent-blankline.nvim" },
  mini                   = { "mini.nvim", "mini.ai", "mini.animate", "mini.bufremove",
                             "mini.clue", "mini.comment", "mini.completion",
                             "mini.cursorword", "mini.diff", "mini.files",
                             "mini.hipatterns", "mini.icons", "mini.indentscope",
                             "mini.jump", "mini.map", "mini.notify",
                             "mini.operators", "mini.pairs", "mini.pick",
                             "mini.starter", "mini.statusline", "mini.surround",
                             "mini.tabline", "mini.trailspace" },
  noice                  = { "noice.nvim" },
  notify                 = { "nvim-notify" },
  dashboard              = { "dashboard-nvim" },
  copilot                = { "copilot.lua" },
  ["treesitter-context"] = { "nvim-treesitter-context" },
  dap                    = { "nvim-dap", "nvim-dap-ui" },
  neotest                = { "neotest" },
  snacks                 = { "snacks.nvim" },
  lazy                   = { "lazy.nvim" },
  ["render-markdown"]    = { "render-markdown.nvim" },
  rainbow                = { "rainbow-delimiters.nvim", "nvim-ts-rainbow", "nvim-ts-rainbow2" },
}

--- Check if a plugin is loaded via lazy.nvim's registry
---@param names string[]
---@return boolean
local function is_plugin_loaded(names)
  -- Check lazy.nvim plugin registry
  local ok, lazy_config = pcall(require, "lazy.core.config")
  if ok and lazy_config.plugins then
    for _, name in ipairs(names) do
      if lazy_config.plugins[name] then
        return true
      end
    end
  end

  -- Fallback: check if the plugin module can be found
  for _, name in ipairs(names) do
    local mod_name = name:gsub("%.nvim$", ""):gsub("%.lua$", ""):gsub("%-", "_")
    if package.loaded[mod_name] then
      return true
    end
  end

  return false
end

--- Load all highlight groups
---@param c table<string, string> resolved colors
---@param opts Seoul256Config
---@return table<string, table>
function M.load(c, opts)
  local highlights = {}

  -- Load core groups
  for _, name in ipairs(core_groups) do
    local ok, group = pcall(require, "seoul256.groups." .. name)
    if ok then
      local hls = group.get(c, opts)
      for k, v in pairs(hls) do
        highlights[k] = v
      end
    end
  end

  -- Load plugin groups
  local load_all = opts.plugins.all
  local auto = opts.plugins.auto

  for mod_name, plugin_names in pairs(plugin_groups) do
    local should_load = load_all
    if not should_load and auto then
      should_load = is_plugin_loaded(plugin_names)
    end
    -- Also check if explicitly enabled in opts.plugins
    if not should_load and opts.plugins[mod_name] then
      should_load = true
    end
    -- Also check explicit disable
    if opts.plugins[mod_name] == false then
      should_load = false
    end

    if should_load then
      local ok, group = pcall(require, "seoul256.groups." .. mod_name)
      if ok then
        local hls = group.get(c, opts)
        for k, v in pairs(hls) do
          highlights[k] = v
        end
      end
    end
  end

  return highlights
end

return M
