require("blink.cmp").build():pwait()

require("blink.cmp").setup({
    keymap = {
        preset = "none",
        ["<Tab>"] = { "select_next", "fallback" },
        ["<S-Tab>"] = { "select_prev" },
        ["<CR>"] = { "select_and_accept", "fallback" },
    },
    completion = {
        menu = {
            draw = {
                align_to = "none",
                gap = 2,
            },
        },
        documentation = {
            auto_show = true,
        },
    },
    sources = {
        default = {
            "lsp",
            "path",
        },
    },
})
