vim.pack.add({
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/saghen/blink.lib",
    "https://github.com/saghen/blink.cmp",
    "https://github.com/akinsho/bufferline.nvim",
    "https://github.com/sainnhe/gruvbox-material",
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/nvim-tree/nvim-tree.lua",
    "https://github.com/nvim-treesitter/nvim-treesitter",
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/iamcco/markdown-preview.nvim",
})

require("options")
require("keymaps")

require("plugins.blink")
require("plugins.bufferline")
require("plugins.formatter")
require("plugins.gruvbox-material")
require("plugins.nvim-lspconfig")
require("plugins.nvim-tree")
require("plugins.nvim-treesitter")
require("plugins.statusline")
require("plugins.telescope")
require("plugins.markdown-preview")
