-- ===================
-- Top priority
-- ===================
vim.loader.enable() -- #1 for performance boost
vim.o.mouse = ""
require("vim._core.ui2").enable() 
require("theme.no_italics"); -- comment out to get italics back

-- ===================
-- Configuration block
-- ===================
require("sys") -- Regarding how Nvim works.
require("map") -- The mappings (not everything is here)
require("plugin") -- Load your plugin's via LazyNvim
require("module") -- The custom modules (prebuilt plugins)
require("server") -- The Lsp Servers
require("theme.toggle") -- Your theme toggle switch (<leader>tt)
require("theme.clear_terminal_highlights") -- Must call after theme is called.
