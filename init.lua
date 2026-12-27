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

-- lua/lazy/
require("lazyc.explore.oil")
require("lazyc.explore.fzf")
require("lazyc.mini.miniclues")
require("lazyc.mini.indent")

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

