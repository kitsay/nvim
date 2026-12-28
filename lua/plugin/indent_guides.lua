local disabled_filetypes = {
    "help",
    "alpha",
    "dashboard",
    "neo-tree",
    "lazy",
    "mason",
    "notify",
    "yazi",
    "fzf",
    "TelescopePrompt",
    "toggleterm",
}

return {
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        event = "VeryLazy",
        -- keys = {
        --     {"<leader>tg", "<cmd>IBLToggle<cr>", "Indent Guides"} 
        -- },
        opts = {
            indent = {
                char = "¦",
            },
            scope = {
                enabled = false,
                show_start = false,
                show_end = false,
            },
            exclude = {
                filetypes = disabled_filetypes,
                buftypes = { "terminal", "nofile", "quickfix", "prompt" },
            },
        },
    },
    {
        "echasnovski/mini.indentscope",
        version = false,
        event = "VeryLazy",
        init = function()
            -- mini.indentscope has no native exclude list, so disable it manually
            vim.api.nvim_create_autocmd("FileType", {
                pattern = disabled_filetypes,
                callback = function()
                    vim.b.miniindentscope_disable = true
                end,
            })

            -- Also catch terminal/prompt/nofile buffers (covers yazi.nvim & fzf-lua floats)
            vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter" }, {
                callback = function(args)
                    local buftype = vim.bo[args.buf].buftype
                    if buftype == "terminal" or buftype == "nofile" or buftype == "prompt" then
                        vim.b[args.buf].miniindentscope_disable = true
                    end
                end,
            })
        end,
        opts = {
            symbol = "¦",
            options = {
                try_as_border = true,
            },
            mappings = {
                object_scope = "is",
                object_scope_with_border = "as",
            },
        },
        config = function(_, opts)
            require("mini.indentscope").setup(opts)
        end,
    },
}

