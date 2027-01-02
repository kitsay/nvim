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
                },
                github_light_default = {
                    LeapLabel = { fg = "#ffffff", bg = "#0969da", style = "bold" },
                    LeapMatch = { fg = "#ffffff", bg = "#9a6700" },
                },
            },
        })

        vim.cmd("colorscheme github_dark") -- or github_light / github_dark_dimmed
    end,
}
