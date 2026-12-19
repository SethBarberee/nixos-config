-- Taken from @pseudometapseudo on Reddit
vim.api.nvim_create_user_command("LspCapabilities", function()
    local curBuf = vim.api.nvim_get_current_buf()
    local clients = vim.lsp.get_clients { bufnr = curBuf }

    for _, client in pairs(clients) do
        local capAsList = {}
        for key, value in pairs(client.server_capabilities) do
            if value and key:find("Provider") then
                local capability = key:gsub("Provider$", "")
                table.insert(capAsList, "- " .. capability)
            end
        end
        table.sort(capAsList) -- sorts alphabetically
        local msg = "# " .. client.name .. "\n" .. table.concat(capAsList, "\n")
        vim.notify(msg, vim.log.levels.TRACE, {
            on_open = function(win)
                local buf = vim.api.nvim_win_get_buf(win)
                vim.api.nvim_set_option_value("tiletype", "markdown", { buf = buf })
            end,
            timeout = 14000,
        })
        vim.fn.setreg("+", "Capabilities = " .. vim.inspect(client.server_capabilities))
    end
end, {})

-- Noob coding from yours truly on a hex to decimal to stop using the internet just to figure these out
vim.api.nvim_create_user_command("HexCalc", function()
    local input = vim.fn.input('Enter value in hex: ')
    local new_s = string.gsub(input, "0x", "")
    local num = tonumber(new_s, 16)
    if num == nil then return end
    vim.print(" = " .. num)
end, {})


-- Create an augroup to group all of our commands
local group_id = vim.api.nvim_create_augroup("user_commands.lua", {}) -- defaults to clear = true

-- Line numbers
-- List of filetypes to ignore my relativenumber/number settings
local number_ftToIgnore = {
    ['help'] = true,
    ['Glance'] = true,
    ['Navbuddy'] = true,
    ['lazy'] = true,
    ['neo-tree'] = true,
    ['qf'] = true
}

vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained", "InsertLeave" }, {
    pattern = { "*" },
    group = group_id,
    callback = function()
        -- NOTE: vista likes to use different filetype names so
        -- we just check to see if it contains vista
        if not number_ftToIgnore[vim.bo.filetype] and not string.find(vim.bo.filetype, 'vista') then
            vim.opt.relativenumber = true
        else
            vim.opt.number = false
            vim.opt.relativenumber = false
        end
    end
})
vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost", "InsertEnter" }, {
    pattern = { "*" },
    group = group_id,
    callback = function()
        if not number_ftToIgnore[vim.bo.filetype] then
            vim.opt.relativenumber = false
            vim.opt.number = true
        end
    end
})
