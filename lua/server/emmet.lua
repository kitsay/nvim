-- ===========================
-- Emmet Language Server
-- ===========================
vim.lsp.config("emmet_language_server", {
    cmd = { "emmet-language-server", "--stdio" },
    filetypes = {
        "html",
        "css",
        "javascriptreact",
        "typescriptreact",
    },
    root_markers = { "package.json", ".git" },
    init_options = {
        -- Prevents Emmet from wrapping every capitalized TSX/JSX word into <Word></Word>
        showExpandedAbbreviation = "inMarkupAndStylesheetFilesOnly",
        showAbbreviationSuggestions = true,
        showSuggestionsAsSnippets = true,
    },
})
vim.lsp.enable("emmet_language_server")
