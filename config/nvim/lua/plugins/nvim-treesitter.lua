require("nvim-treesitter").install({
    "bash",
    "c",
    "diff",
    "go",
    "json",
    "lua",
    "markdown",
    "python",
    "toml",
    "vim",
    "vimdoc",
})

vim.treesitter.language.register("markdown", { "quarto" })
