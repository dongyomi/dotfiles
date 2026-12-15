vim.diagnostic.config({
    virtual_text = true,
    severity_sort = true,
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "",
            [vim.diagnostic.severity.WARN] = "",
            [vim.diagnostic.severity.INFO] = "",
            [vim.diagnostic.severity.HINT] = "",
        },
        numhl = {
            [vim.diagnostic.severity.ERROR] = "DiagnosticError",
            [vim.diagnostic.severity.WARN] = "DiagnosticWarn",
            [vim.diagnostic.severity.INFO] = "DiagnosticInfo",
            [vim.diagnostic.severity.HINT] = "DiagnosticHint",
        },
    },
})

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" },
            },
        },
    },
})

vim.lsp.enable({ "gopls", "lua_ls", "pyright", "taplo" })

vim.api.nvim_set_hl(0, "DiagnosticError", {
    fg = "#ea6962",
})

vim.api.nvim_set_hl(0, "DiagnosticWarn", {
    fg = "#d8a657",
})

vim.api.nvim_set_hl(0, "DiagnosticInfo", {
    fg = "#7daea3",
})

vim.api.nvim_set_hl(0, "DiagnosticHint", {
    fg = "#89b482",
})
