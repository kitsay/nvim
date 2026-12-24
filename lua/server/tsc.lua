-- ===========================
-- TypeScript (tsc LSP)
-- ===========================
vim.lsp.config("tsc", {
    cmd = { "tsc", "--lsp", "--stdio" },
    filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
    },
    root_markers = {
        "tsconfig.json",
        "jsconfig.json",
        "package.json",
        ".git",
    },
    -- Capabilities are inherited automatically from vim.lsp.config("*", ...)
    settings = {
        ["js/ts"] = {
            inlayHints = {
                parameterNames = {
                    enabled = "literals", -- "none" | "literals" | "all"
                    suppressWhenArgumentMatchesName = true,
                },
                parameterTypes = { enabled = true },
                variableTypes = { enabled = true },
                propertyDeclarationTypes = { enabled = true },
                functionLikeReturnTypes = { enabled = true },
                enumMemberValues = { enabled = true },
            },
        },
    },
})
vim.lsp.enable("tsc")
