-- Treesitter folds by default, LSP folds where the server supports them (../core/lsp.lua)
vim.o.foldmethod = "expr"
vim.o.foldexpr = vim.treesitter.foldexpr
vim.o.foldcolumn = "1"
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.opt.fillchars = {
    foldopen = "",
    foldclose = "",
    fold = " ",
    foldsep = " ",
    foldinner = " ",
    diff = "╱",
    eob = " ",
}

-- Splits line {lnum} into `{text, highlight}` chunks from its treesitter captures
local function ts_line_chunks(lnum)
    local line = vim.fn.getline(lnum)
    local row = lnum - 1
    local hl = {} ---@type table<integer, string>
    for _, c in ipairs(vim.treesitter.get_captures(0, row)) do
        if not c.capture:find("^_") then
            local from = c.row < row and 0 or c.col
            local to = c.end_row > row and #line or math.min(c.end_col, #line)
            for i = from + 1, to do
                hl[i] = "@" .. c.capture .. "." .. c.lang
            end
        end
    end

    local chunks = {}
    for i = 1, #line do
        local last = chunks[#chunks]
        if last and last[2] == hl[i] then
            last[1] = last[1] .. line:sub(i, i)
        else
            chunks[#chunks + 1] = { line:sub(i, i), hl[i] }
        end
    end
    local tab = (" "):rep(vim.bo.tabstop)
    for _, chunk in ipairs(chunks) do
        chunk[1] = chunk[1]:gsub("\t", tab)
    end
    return chunks
end

-- First folded line, highlighted, plus `󰇘 󰁂 <lines> <percent>%`
vim.o.foldtext = function()
    local text = vim.lsp.foldtext()
    if type(text) == "string" then
        text = ts_line_chunks(vim.v.foldstart)
    else
        -- Copy: the LSP returns its cached chunks, appending would grow them on every redraw
        text = vim.list_extend({}, text)
    end
    local lines = vim.v.foldend - vim.v.foldstart
    local percent = lines / vim.api.nvim_buf_line_count(0) * 100
    table.insert(text, { (" 󰇘 󰁂 %d %d%%"):format(lines, percent), "MoreMsg" })
    return text
end

-- Signs, fold column, then right-aligned line numbers; wrapped lines get no number
vim.o.statuscolumn = "%s%C%=%{v:virtnum > 0 ? '' : (v:relnum ? v:relnum : v:lnum)} "
