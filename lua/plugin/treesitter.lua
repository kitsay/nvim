return {
    "nvim-treesitter/nvim-treesitter",
    -- 1. Lazy-load on file open or TS commands instead of startup
    event = { "BufReadPre", "BufNewFile" },
    cmd = { "TSInstall", "TSUpdate", "TSUninstall", "TSLog" },
    build = ":TSUpdate",
    config = function()
        -- 2. Move FileType setup to init (or keep here) without calling .install() on every boot
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                local buf = args.buf
                -- Skip non-file buffers (dashboards, prompts, terminals)
                if vim.bo[buf].buftype ~= "" then
                    return
                end

                -- 3. Defer starting Treesitter by 1 tick (vim.schedule) so the file renders
                -- immediately without freezing the UI for 500ms on heavy parsers like .tsx
                vim.schedule(function()
                    if not vim.api.nvim_buf_is_valid(buf) then
                        return
                    end
                    if not pcall(vim.treesitter.start, buf) then
                        return
                    end

                    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    vim.wo[0][0].foldmethod = "expr"
                    vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
                    vim.wo[0][0].foldlevel = 99
                end)
            end,
        })
    end,
}
