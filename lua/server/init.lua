-- ==========================================
-- Core setup
-- ==========================================
require("server.diagnostic")
require("server.map")
require("server.lsp")
require("server.log")

-- ==========================================
-- Register all LSP configs (lazy by default)
-- ==========================================
local servers = {
    "server.HighLevel.lua_ls",
    "server.HighLevel.pyright",
    "server.LowLevel.clang",
    "server.LowLevel.rust_analyzer",
    "server.LowLevel.zls",
    "server.Utilities.jsonls",
    "server.Web.css_ls",
    "server.Web.html",
    "server.Web.gopls",
    "server.emmet",
    "server.tsc",
}

for _, server in ipairs(servers) do
    require(server)
end

-- ==========================================
-- Disable semantic tokens on attach
-- ==========================================
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client then
            client.server_capabilities.semanticTokensProvider = nil
        end
    end,
})
