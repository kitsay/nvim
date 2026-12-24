local M = {}
local file = vim.fn.stdpath("data") .. "/theme.txt"

function M.get()
    return vim.g.colors_name
end

function M.set(name)
    local ok = pcall(vim.cmd.colorscheme, name)
    if not ok then
        vim.notify("Theme not found: " .. name, vim.log.levels.ERROR)
    end
    return ok
end

function M.setup()
    -- Load the saved theme on startup
    local f = io.open(file, "r")
    if f then
        local name = f:read("*l")
        f:close()
        if name and name ~= "" then
            M.set(name)
        end
    end

    -- Save automatically whenever the theme changes
    vim.api.nvim_create_autocmd("ColorScheme", {
        callback = function()
            local name = vim.g.colors_name
            if name then
                local w = io.open(file, "w")
                if w then
                    w:write(name)
                    w:close()
                end
            end
        end,
    })
end

return M
