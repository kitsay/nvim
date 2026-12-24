vim.keymap.set("n", "<leader>gg", function()
    local root = vim.fs.root(0, ".git")
    if not root then
        vim.notify("Not inside a Git repo", vim.log.levels.WARN)
        return
    end

    local laststatus = vim.o.laststatus
    local showtabline = vim.o.showtabline

    vim.cmd.tabnew()
    local buf = vim.api.nvim_get_current_buf()
    vim.bo[buf].bufhidden = "wipe"
    vim.o.laststatus = 0
    vim.o.showtabline = 0

    vim.fn.jobstart({ "gitui" }, {
        term = true,
        cwd = root,
        on_exit = function()
            vim.o.laststatus = laststatus
            vim.o.showtabline = showtabline
            pcall(vim.api.nvim_buf_delete, buf, { force = true })
        end,
    })
    vim.cmd.startinsert()
end, { desc = "Open gitui" })
