-- ===========================
-- File Exploration & Navigation
-- ===========================
return {
    {
        "mikavilpas/yazi.nvim",
        version = "*",

        -- Note: This avoids the quickfix list unlike
        -- lazy = false
        event = "VeryLazy",
        dependencies = {
            { "nvim-lua/plenary.nvim", lazy = true },
        },
        keys = {
            { ",", mode = { "n", "v" }, "<cmd>Yazi<cr>", desc = "Open yazi at current file" },
        },
        opts = {
            open_for_directories = true,
            yazi_floating_window_border = "none", -- see border types below
            yazi_floating_window_winblend = 0, -- 0-100 transparency
            floating_window_scaling_factor = 1, -- window size %
            yazi_floating_window_zindex = 100,
            highlight_groups = {
                hovered_buffer = nil, -- customize hover highlight
                hovered_buffer_in_same_directory = nil,
            },
        },
        init = function()
            vim.g.loaded_netrwPlugin = 1
        end,
    },
    {
        "ibhagwan/fzf-lua",
        event = "VeryLazy",
        opts = {
            ui_select = {},
            file_icon_padding = " ",
            winopts = {
                height = 0.85,
                width = 0.80,
                row = 0.35,
                col = 0.50,
                border = "rounded",
                wrap = true,
                preview = {
                    delay = 0,
                    border = "rounded",
                    wrap = "wrap",
                    hidden = "nohidden",
                    vertical = "down:45%",
                    horizontal = "right:60%",
                    layout = "flex",
                    flip_columns = 120,
                },
            },
            fzf_opts = {
                ["--wrap"] = true,
            },
            fzf_colors = true,
            files = {
                prompt = " ",
                multiprocess = true,
                git_icons = true,
                file_icons = true,
                color_icons = true,
                no_ignore = true,
            },
            grep = {
                prompt = " ",
                input_prompt = "Grep  ",
                multiprocess = true,
                git_icons = true,
                file_icons = true,
                color_icons = true,
            },
        },
        config = function(_, opts)
            require("fzf-lua").setup(opts)
            require("lazyc.explore.fzf_map")
        end,
    },

    {
        url = "https://codeberg.org/andyg/leap.nvim",
        lazy = true,
        keys = {
            { "m", "<Plug>(leap-forward)", mode = { "n", "x", "o" }, desc = "Leap forward" },
            { "M", "<Plug>(leap-backward)", mode = { "n", "x", "o" }, desc = "Leap backward" },
            { "gm", "<Plug>(leap-from-window)", mode = { "n" }, desc = "Leap from window" },
        },
        config = function()
            require("leap").setup({
                max_phase_one_targets = nil,
                max_highlighted_traversal_targets = 10,
                case_sensitive = false,
                equivalence_classes = { " \t\r\n" },
                substitute_chars = {},
                safe_labels = "sfnut/SFNLHMUGTZ?",
                labels = "sfnjklhodweimbuyvrgtaqpcxz/SFNJKLHODWEIMBUYVRGTAQPCXZ?",
                special_keys = {
                    repeat_search = "<enter>",
                    next_phase_one_target = "<enter>",
                    next_target = { "<enter>", ";" },
                    prev_target = { "<tab>", "," },
                    next_group = "<space>",
                    prev_group = "<tab>",
                    multi_accept = "<enter>",
                    multi_revert = "<backspace>",
                },
            })

            -- Restore highlighting for unlabeled phase-one targets (replaces removed option)
            require("leap").opts.on_beacons = function(targets)
                for _, t in ipairs(targets) do
                    if not t.label and not t.beacon and t.chars and t.is_previewable ~= false then
                        t.beacon = { 0, { virt_text = { { table.concat(t.chars), "LeapMatch" } } } }
                    end
                end
            end
        end,
    },
    -- {
    --   "kdheepak/lazygit.nvim",
    --   lazy = true,
    --   cmd = {
    --     "LazyGit",
    --     "LazyGitConfig",
    --     "LazyGitCurrentFile",
    --     "LazyGitFilter",
    --     "LazyGitFilterCurrentFile",
    --   },
    --   dependencies = {
    --     "nvim-lua/plenary.nvim",
    --   },
    --   keys = {
    --     { "<M-g>", "<cmd>LazyGitCurrentFile<cr>", desc = "Open Repo of current file" },
    --   },
    --   config = function()
    --     vim.g.lazygit_floating_window_winblend = 0
    --     vim.g.lazygit_floating_window_scaling_factor = 1
    --     vim.g.lazygit_floating_window_border_chars = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" }
    --     vim.g.lazygit_use_neovim_remote = 0 -- fallback to 0 if neovim-remote not installed
    --   end,
    -- },
}
