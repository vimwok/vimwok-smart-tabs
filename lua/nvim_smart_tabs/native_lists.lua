local M = {}
function M.buffers()
    local current, items, digits = vim.api.nvim_get_current_buf(), {}, 4
    for _, info in ipairs(vim.fn.getbufinfo()) do
        if vim.bo[info.bufnr].buftype == "" and (info.listed == 1 or info.changed == 1 or #info.windows > 0)
            and (info.name ~= "" or info.changed == 1 or #info.windows > 0) then
            digits = math.max(digits, #tostring(info.bufnr))
            items[#items + 1] = info
        end
    end
    table.sort(items, function(a, b)
        if (a.bufnr == current) ~= (b.bufnr == current) then return a.bufnr == current end
        return a.lastused == b.lastused and a.bufnr < b.bufnr or a.lastused > b.lastused
    end)
    for _, entry in ipairs(items) do entry.id = string.format("%0" .. digits .. "d", entry.bufnr) end
    vim.ui.select(items, { prompt = "Open files",
        footer = "[ ID+Enter open | text filter | % current | + unsaved | h hidden | Esc/q close ]",
        match = function(query, entry, text)
            if query:match("^%d+$") then return entry.id:find(query, 1, true) ~= nil end
            return vim.fn.tolower(text):find(vim.fn.tolower(query), 1, true) ~= nil
        end,
        format_item = function(entry)
            local name = entry.name == "" and "[No Name]" or vim.fn.fnamemodify(entry.name, ":~:.")
            local flags = (entry.bufnr == current and "%" or "") .. (entry.changed == 1 and "+" or "")
                .. (#entry.windows == 0 and "h" or "")
            return entry.id .. "  " .. vim.fn.strtrans(name) .. (flags ~= "" and ("  " .. flags) or "")
        end }, function(entry) if entry then require("nvim_editor_core").focus_buffer(entry.bufnr) end end)
end
function M.tabs()
    local items = {}
    for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
        local buf = vim.api.nvim_win_get_buf(vim.api.nvim_tabpage_get_win(tab))
        items[#items + 1] = { tab = tab, buf = buf, number = vim.api.nvim_tabpage_get_number(tab) }
    end
    vim.ui.select(items, { prompt = "Open tabs", format_item = function(entry)
        local name = vim.api.nvim_buf_get_name(entry.buf)
        return entry.number .. ". " .. (name == "" and "[No Name]" or vim.fn.fnamemodify(name, ":~:."))
            .. (vim.bo[entry.buf].modified and " +" or "")
    end }, function(entry)
        if entry and vim.api.nvim_tabpage_is_valid(entry.tab) then vim.api.nvim_set_current_tabpage(entry.tab) end
    end)
end

return M
