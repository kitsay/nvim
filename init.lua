-- 1. Catch Lua themes and plugins as they set colors
local set_hl = vim.api.nvim_set_hl
vim.api.nvim_set_hl = function(ns, name, val)
  if val.italic or (val.cterm and val.cterm.italic) then
    val = vim.deepcopy(val)
    if val.italic then val.italic = false end
    if val.cterm then val.cterm.italic = false end
  end
  return set_hl(ns, name, val)
end

-- 2. Clean up anything that slipped past
local function no_italics()
  for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
    local cterm = hl.cterm or {}
    if not hl.link and (hl.italic or cterm.italic) then
      cterm.italic = false
      set_hl(0, name, { italic = false, cterm = cterm, update = true })
    end
  end
end

local group = vim.api.nvim_create_augroup("NoItalics", { clear = true })
local later = function() vim.schedule(no_italics) end

vim.api.nvim_create_autocmd(
  { "ColorScheme", "VimEnter", "FileType", "LspAttach" },
  { group = group, callback = later }
)
vim.api.nvim_create_autocmd("User", {
  group = group, pattern = "LazyLoad", callback = later,
})
-- vim thing
vim.o.mouse = ""
-- must load first
vim.loader.enable()
require("vim._core.ui2").enable()

-- your core
require("sys")
require("map")
require("plugin")

-- your local modules
require("module")

-- VimEnter Stuff
-- Load at last
require("server")
require("lazyc.mini.tabline_motion")

require("theme.toggle")
local function clear_term_colors()
  for i = 0, 15 do
    vim.g["terminal_color_" .. i] = nil
  end
end

-- Run immediately after your colorscheme loads
clear_term_colors()

-- Re-run automatically if you switch colorschemes later
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = clear_term_colors,
})

