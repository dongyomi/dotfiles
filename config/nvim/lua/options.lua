local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"

opt.cursorline = true

opt.fillchars = { eob = " " }
opt.list = true
opt.listchars = { tab = "  ", space = " ", trail = "•", nbsp = "␣", eol = " " }

opt.scrolloff = 10

opt.breakindent = true
opt.expandtab = true
opt.shiftwidth = 0
opt.softtabstop = 2
opt.tabstop = 2

opt.termguicolors = true

opt.splitbelow = true
opt.splitright = true

opt.cmdheight = 1
opt.laststatus = 3
opt.statusline = "%!v:lua.plugin_statusline()"

opt.timeoutlen = 1500
opt.updatetime = 250

opt.undofile = true
