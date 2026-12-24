local M = {}

local dark = "tokyonight-moon"
local light = "catppuccin-latte"

function M.toggle()
    local next_theme = (vim.g.colors_name == dark) and light or dark
    local ok = pcall(vim.cmd.colorscheme, next_theme)
    if not ok then
        vim.notify("Theme not found: " .. next_theme, vim.log.levels.ERROR)
    end
end

function M.setup()
    vim.keymap.set("n", "<leader>bg", M.toggle, { desc = "Toggle dark/light theme" })
end

return M
