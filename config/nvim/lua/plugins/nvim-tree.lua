vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("nvim-tree").setup({
    on_attach = function(bufnr)
        local api = require("nvim-tree.api")
        local opt = { buffer = bufnr, noremap = true, silent = true, nowait = true }
        local map = function(key, fun)
            vim.keymap.set("n", key, fun, opt)
        end

        map("<BS>", api.node.navigate.parent_close)
        map("<S-BS>", api.tree.collapse_all)
        map("<CR>", function()
            api.node.open.edit(nil, { focus = true })
        end)
        map("<C-v>", api.node.open.vertical)
        map("<C-s>", api.node.open.horizontal)
        map("a", api.fs.create)
        map("c", api.fs.copy.node)
        map("d", api.fs.remove)
        map("e", api.tree.expand_all)
        map("p", api.fs.paste)
        map("r", api.fs.rename_full)
        map("y", api.fs.copy.absolute_path)
        map("h", api.tree.change_root_to_node)
    end,
    view = {
        width = 40,
    },
    renderer = {
        root_folder_label = function()
            return ".."
        end,
        symlink_destination = false,
        indent_markers = {
            enable = true,
            inline_arrows = false,
        },
        icons = {
            web_devicons = {
                file = {
                    enable = false,
                    color = false,
                },
            },
            show = {
                folder_arrow = false,
                git = false,
            },
        },
    },
    diagnostics = {
        enable = true,
        show_on_dirs = true,
        icons = {
            info = "",
            hint = "",
            warning = "w ",
            error = "e ",
        },
    },
    filters = {
        enable = false,
    },
})

vim.api.nvim_set_hl(0, "NvimTreeNormal", { fg = "#d4be98", bg = "#1d2021" })
vim.api.nvim_set_hl(0, "NvimTreeNormalNC", { fg = "#d4be98", bg = "#1d2021" })
vim.api.nvim_set_hl(0, "NvimTreeEndOfBuffer", { fg = "#d4be98", bg = "#1d2021" })
