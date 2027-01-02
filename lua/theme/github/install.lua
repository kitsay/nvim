return {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = false,
    priority = 1000,
    config = function()
        require("github-theme").setup({
            options = {
                styles = {
                    comments = "NONE",
                    functions = "NONE",
                    keywords = "NONE",
                    variables = "NONE",
                    conditionals = "NONE",
                    constants = "NONE",
                    numbers = "NONE",
                    operators = "NONE",
                    strings = "NONE",
                    types = "NONE",
                },
            },
            groups = {
                all = {
                    Italic = { style = "NONE" },
                    ["@markup.italic"] = { style = "NONE" },
                    ["@text.emphasis"] = { style = "NONE" },
                },
                github_dark_default = {
                    LeapLabel = { fg = "#ffffff", bg = "#1f6feb", style = "bold" },
                    LeapMatch = { fg = "#ffffff", bg = "#9e6a03" },
                    FzfLuaFzfMatch = { fg = "#ffa657", style = "bold" },

                    WinSeparator = { fg = "#58a6ff", style = "bold" },
                    FloatBorder = { fg = "#58a6ff", style = "bold" },
                    FzfLuaBorder = { fg = "#58a6ff", style = "bold" },
                    FloatTitle = { fg = "#ffffff", bg = "#1f6feb", style = "bold" },
                    FzfLuaTitle = { fg = "#ffffff", bg = "#1f6feb", style = "bold" },
                    FzfLuaPreviewTitle = { fg = "#ffffff", bg = "#1f6feb", style = "bold" },

                    -- Because the cursor line a bit too strong
                    CursorLine = { bg = "#263246" },
                    CursorLineNr = { fg = "#ffa657", style = "bold" },

                    IblIndent = { fg = "#484f58" },
                },
                github_light_default = {
                    WinSeparator = { fg = "#0969da", style = "bold" },
                    FloatBorder = { fg = "#0969da", style = "bold" },
                    FzfLuaBorder = { fg = "#0969da", style = "bold" },
                    FloatTitle = { fg = "#ffffff", bg = "#0969da", style = "bold" },
                    FzfLuaTitle = { fg = "#ffffff", bg = "#0969da", style = "bold" },
                    FzfLuaPreviewTitle = { fg = "#ffffff", bg = "#0969da", style = "bold" },

                    LeapLabel = { fg = "#ffffff", bg = "#0969da", style = "bold" },
                    LeapMatch = { fg = "#ffffff", bg = "#9a6700" },
                    FzfLuaFzfMatch = { fg = "#bc4c00", style = "bold" },

                    IblIndent = { fg = "#afb8c1" },
                },
            },
        })
    end,
}
