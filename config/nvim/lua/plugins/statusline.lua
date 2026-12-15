local function status_mode()
    local mode_list = {
        n = "%#StatuslineModeWhite# N %*",
        i = "%#StatuslineModeCyan# I %*",
        v = "%#StatuslineModeMagenta# V %*",
        V = "%#StatuslineModeMagenta# V %*",
        ["\22"] = "%#StatuslineModeMagenta# V %*",
        c = "%#StatuslineModeBlue# C %*",
        t = "%#StatuslineModeGreen# T %*",
        R = "%#StatuslineModeRed# R %*",
        s = "%#StatuslineModeYellow# S %*",
        S = "%#StatuslineModeYellow# S %*",
        ["\19"] = "%#StatuslineModeYellow# S %*",
    }
    local mode = mode_list[vim.fn.mode()]

    return mode
end

local function status_diagnostic()
    local diag_list = { "%#DiagnosticError#e", "%#DiagnosticWarn#w", "%#DiagnosticInfo#i", "%#DiagnosticHint#h" }
    local diag_count = vim.diagnostic.count(0)
    local diag = ""

    for i = 1, 4 do
        if diag_count[i] and diag_count[i] > 0 then
            diag = diag .. diag_list[i] .. diag_count[i] .. "%*" .. " "
        end
    end

    return diag
end

local status_extention = {
    [""] = { filepath = "[No Name]" },
    NvimTree = { filepath = "[Explorer]" },
    TelescopePrompt = { filepath = "[Telescope]" },
}

function _G.plugin_statusline()
    local filetype = vim.bo.filetype
    local filepath = "%F%{(&modified || &readonly || !&modifiable) ? ' ' : ''}%m%r"
    local extention = status_extention[filetype]

    if extention then
        filepath = extention.filepath
        filetype = ""
    end

    return status_mode() .. " " .. filepath .. " " .. status_diagnostic() .. "%=" .. filetype .. " %l:%c "
end

vim.api.nvim_set_hl(0, "StatuslineModeBlue", { bg = "#7daea3", fg = "#1d2021", bold = true })
vim.api.nvim_set_hl(0, "StatuslineModeCyan", { bg = "#89b482", fg = "#1d2021", bold = true })
vim.api.nvim_set_hl(0, "StatuslineModeGreen", { bg = "#a9b665", fg = "#1d2021", bold = true })
vim.api.nvim_set_hl(0, "StatuslineModeMagenta", { bg = "#d3869b", fg = "#1d2021", bold = true })
vim.api.nvim_set_hl(0, "StatuslineModeRed", { bg = "#ea6962", fg = "#1d2021", bold = true })
vim.api.nvim_set_hl(0, "StatuslineModeWhite", { bg = "#d4be98", fg = "#1d2021", bold = true })
vim.api.nvim_set_hl(0, "StatuslineModeYellow", { bg = "#d8a657", fg = "#1d2021", bold = true })
