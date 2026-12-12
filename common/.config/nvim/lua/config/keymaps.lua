-- Load Keybindings from nvim/lua/config/keymaps.vim (shared vimscript configs)
local sep = package.config:sub(1, 1)
vim.cmd("source " .. vim.fn.stdpath("config") .. sep .. "lua" .. sep .. "config" .. sep .. "keymaps.vim")

vim.keymap.set({ "n" }, "<C-,>", "<cmd>edit " .. vim.fn.expand(vim.fn.stdpath("config")) .. sep .. "init.lua<cr>",
    { desc = "open neovim config" })

vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { desc = "Copy to system clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from system clipboard" })
-- Disable [Ctrl + p] to paste in edit mode; avoids accidentally pressing `p` when actually doing `Ctrl + [`
vim.keymap.set("i", "<C-p>", "<Nop>", { noremap = true, silent = true })

-- Remap for dealing with word wrap
vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Move to window using the <ctrl> hjkl keys
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to left window", remap = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to lower window", remap = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to upper window", remap = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to right window", remap = true })

-- Resize window using <ctrl> arrow keys
vim.keymap.set("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase window width" })

-- Auto add undo breakpoints at different points, while typing
vim.keymap.set("i", "<C-BS>", "<C-g>u<C-w>", { desc = "Add undo breakpoint and delete last word" })
vim.keymap.set("i", ",", ",<C-g>u", { desc = "Auto add undo breakpoints on ','" })
vim.keymap.set("i", ".", ".<C-g>u", { desc = "Auto add undo breakpoints on '.'" })
vim.keymap.set("i", ";", ";<C-g>u", { desc = "Auto add undo breakpoints on ';'" })

-- Save file
vim.keymap.set({ "i", "x", "n", "s" }, "<C-s>", "<cmd>wa<cr><esc>", { desc = "Save all files" })
vim.keymap.set({ "i", "x", "n", "s" }, "<C-q>", "<cmd>q<cr><esc>", { desc = "Quit Neovim without saving" })

-- Close Current Buffer
local save_and_close_buffer = function()
    if vim.bo.modified then
        -- Unnamed buffer: nowhere to save, so confirm discarding instead
        if vim.api.nvim_buf_get_name(0) == "" then
            if vim.fn.confirm("Discard unsaved changes?", "&Yes\n&No", 2) == 1 then
                Snacks.bufdelete({ force = true })
            end
            return
        end
        vim.cmd.write()
    end
    Snacks.bufdelete()
end
vim.keymap.set({ "n", "v" }, "<leader>bx", save_and_close_buffer, { desc = "Save and close current buffer" })
vim.keymap.set({ "n", "v" }, "<leader>xb", save_and_close_buffer, { desc = "Save and close current buffer" })

vim.keymap.set("n", "<leader>xt", "<cmd>tabclose<cr>", { desc = "Close current tab" })

-- Clear searches
vim.keymap.set({ "i", "n" }, "<Esc>", function()
    vim.cmd.nohlsearch()
    if vim.api.nvim_get_mode().mode:sub(1, 1) == "i" then
        -- Keeps multicursors: leaving Insert mode shouldn't drop them
        vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "n", false)
        return
    end
    vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
    vim.cmd.diffupdate()
end, { desc = "Escape, clear hlsearch and multicursors" })

local diagnostic_goto = function(next, severity)
    severity = severity and vim.diagnostic.severity[severity] or nil
    return function()
        vim.diagnostic.jump({ count = next and 1 or -1, severity = severity, float = true })
        vim.cmd("normal! zz")
    end
end
vim.keymap.set("n", "]d", diagnostic_goto(true), { desc = "Next Diagnostic" })
vim.keymap.set("n", "[d", diagnostic_goto(false), { desc = "Prev Diagnostic" })
vim.keymap.set("n", "]e", diagnostic_goto(true, "ERROR"), { desc = "Next Error" })
vim.keymap.set("n", "[e", diagnostic_goto(false, "ERROR"), { desc = "Prev Error" })
vim.keymap.set("n", "]w", diagnostic_goto(true, "WARN"), { desc = "Next Warning" })
vim.keymap.set("n", "[w", diagnostic_goto(false, "WARN"), { desc = "Prev Warning" })
vim.keymap.set("n", "]q", "<cmd>cnext<cr>zz", { desc = "Quickfix: Next" })
vim.keymap.set("n", "[q", "<cmd>cprev<cr>zz", { desc = "Quickfix: Previous" })
vim.keymap.set("n", "<leader>cq", function()
    vim.diagnostic.setqflist()
end, { desc = "Project Diagnostics -> Quickfix" })

-- Center cursor
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Prev search result" })
