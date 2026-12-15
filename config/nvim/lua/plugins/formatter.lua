local formatter = {
    go = { name = "gofmt", cmd = "gofmt" },
    json = { name = "jq", cmd = "jq ." },
    lua = { name = "stylua", cmd = "stylua --stdin-filepath % --search-parent-directories -" },
    python = { name = "ruff_format", cmd = "ruff format --stdin-filename % -" },
    quarto = { name = "ruff_format", cmd = "ruff format --stdin-filename % -" },
    toml = { name = "taplo", cmd = "taplo fmt -" },
}

vim.api.nvim_create_autocmd("BufWritePre", {
    callback = function(args)
        local buf = args.buf
        local fmt = formatter[vim.bo[buf].filetype]
        local cmd = fmt and fmt.cmd or nil

        if cmd then
            local bufname = vim.api.nvim_buf_get_name(buf)
            local resolve = cmd:gsub("%%", function()
                return vim.fn.shellescape(bufname)
            end)

            local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
            local input = table.concat(lines, "\n")

            local output = vim.fn.system(resolve, input)

            if vim.v.shell_error == 0 then
                local result = vim.split(output, "\n", { plain = true })
                if result[#result] == "" then
                    table.remove(result)
                end
                vim.api.nvim_buf_set_lines(buf, 0, -1, false, result)
            else
                vim.notify(string.format("%s failed\n%s", fmt.name, vim.trim(output)), vim.log.levels.ERROR)
            end
        end
    end,
})
