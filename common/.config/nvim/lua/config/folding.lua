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

-- Cuts {text} to at most {max} display cells
local function truncate(text, max)
    local out, width = {}, 0
    for _, char in ipairs(vim.fn.split(text, "\\zs")) do
        local char_width = vim.fn.strdisplaywidth(char)
        if width + char_width > max then
            break
        end
        out[#out + 1] = char
        width = width + char_width
    end
    return table.concat(out), width
end

-- First folded line, highlighted, plus `󰇘 󰁂 <lines> <percent>%`
vim.o.foldtext = function()
    local text = vim.lsp.foldtext()
    if type(text) == "string" then
        text = ts_line_chunks(vim.v.foldstart)
    end
    local lines = vim.v.foldend - vim.v.foldstart
    local percent = lines / vim.api.nvim_buf_line_count(0) * 100
    local suffix = (" 󰇘 󰁂 %d %d%%"):format(lines, percent)
    local suffix_width = vim.fn.strdisplaywidth(suffix)

    -- Right edge: `textwidth` like ufo, or the window's text area when it's 0
    local win = vim.api.nvim_get_current_win()
    local right = vim.api.nvim_win_get_width(win) - vim.fn.getwininfo(win)[1].textoff
    if vim.bo.textwidth > 0 then
        right = math.min(right, vim.bo.textwidth)
    end

    -- Long lines are cut so the suffix always stays visible
    local chunks, width = {}, 0
    for _, chunk in ipairs(text) do
        local chunk_width = vim.fn.strdisplaywidth(chunk[1])
        if width + chunk_width > right - suffix_width then
            local cut, cut_width = truncate(chunk[1], right - suffix_width - width)
            chunks[#chunks + 1] = { cut, chunk[2] }
            width = width + cut_width
            break
        end
        chunks[#chunks + 1] = chunk
        width = width + chunk_width
    end

    chunks[#chunks + 1] = { (" "):rep(math.max(right - width - suffix_width, 0)) }
    chunks[#chunks + 1] = { suffix, "MoreMsg" }
    return chunks
end

-- Signs, fold column, then right-aligned line numbers; wrapped lines get no number
vim.o.statuscolumn = "%s%C%=%{v:virtnum > 0 ? '' : (v:relnum ? v:relnum : v:lnum)} "
