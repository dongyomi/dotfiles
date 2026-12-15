vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = { silent = true }
local map = function(key, fun)
    vim.keymap.set("n", key, fun, opt)
end

map("<leader>r", "<cmd>restart<cr>")

map("<C-h>", "<cmd>wincmd h<cr>")
map("<C-j>", "<cmd>wincmd j<cr>")
map("<C-k>", "<cmd>wincmd k<cr>")
map("<C-l>", "<cmd>wincmd l<cr>")
map("<A-k>", "<cmd>resize -2<cr>")
map("<A-j>", "<cmd>resize +2<cr>")
map("<A-h>", "<cmd>vertical resize -2<cr>")
map("<A-l>", "<cmd>vertical resize +2<cr>")
map("<leader>v", "<cmd>vs<cr>")
map("<leader>s", "<cmd>sp<cr>")
map("<leader>q", "<cmd>q<cr>")
map("<leader>Q", "<cmd>q!<cr>")

map("<leader>w", "<cmd>w<cr>")
map("<leader>x", function()
    if vim.bo.buftype == "terminal" then
        vim.cmd("bd!")
    else
        vim.cmd("bd")
    end
end)
map("<leader>X", "<cmd>%bd<cr>")

map("<leader>e", "<cmd>NvimTreeToggle<cr>")

map("<leader>b", "<cmd>Telescope buffers<cr>")
map("<leader>d", "<cmd>Telescope diagnostics<cr>")
map("<leader>f", "<cmd>Telescope find_files<cr>")
map("<leader>g", "<cmd>Telescope live_grep<cr>")
map("<leader>t", "<cmd>Telescope<cr>")

map("<leader>p", "<cmd>MarkdownPreview<cr>")

map("<leader><leader>", "<cmd>b#<cr>")
map("<Tab>", "<cmd>BufferLineCycleNext<cr>")
map("<S-Tab>", "<cmd>BufferLineCyclePrev<cr>")
map("<A-1>", "<cmd>BufferLineGoToBuffer 1<cr>")
map("<A-2>", "<cmd>BufferLineGoToBuffer 2<cr>")
map("<A-3>", "<cmd>BufferLineGoToBuffer 3<cr>")
map("<A-4>", "<cmd>BufferLineGoToBuffer 4<cr>")
map("<A-5>", "<cmd>BufferLineGoToBuffer 5<cr>")
map("<A-6>", "<cmd>BufferLineGoToBuffer 6<cr>")
map("<A-7>", "<cmd>BufferLineGoToBuffer 7<cr>")
map("<A-8>", "<cmd>BufferLineGoToBuffer 8<cr>")

map("<ESC>", "<cmd>nohls<cr>")
