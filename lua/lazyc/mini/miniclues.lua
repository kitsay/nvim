return function(opts)
  local clue = require("mini.clue")
  clue.setup(opts)

  local fts = { "oil", "toggleterm", "neo-tree", "lazy", "mason" }
  local bts = { "terminal", "acwrite", "nofile", "prompt" }

  local function enable(buf)
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(buf) then return end
      if vim.tbl_contains(fts, vim.bo[buf].filetype)
        or vim.tbl_contains(bts, vim.bo[buf].buftype) then
        clue.enable_buf_triggers(buf)
      end
    end)
  end

  vim.api.nvim_create_autocmd({ "BufEnter", "FileType", "TermOpen" }, {
    group = vim.api.nvim_create_augroup("MiniClueSpecial", { clear = true }),
    callback = function(ev) enable(ev.buf) end,
  })
  enable(vim.api.nvim_get_current_buf())
end
