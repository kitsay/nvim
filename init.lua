-- Call this very first
-- Note: Some theme specific overrides could be there in theme/.
require("theme.no_italics"); -- comment out to get italics back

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

-- This makes the :terminal colors get your exact terminal colors not the theme defined colors.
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

