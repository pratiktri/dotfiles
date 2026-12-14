return {
    -- icons
    { "nvim-tree/nvim-web-devicons", commit = "ff24e6b2dca4468aceb55418aa6938273dadb8eb" },

    -- ui components
    { "MunifTanjim/nui.nvim", commit = "10fc361835c856ba4233ef5ea135b919bf3dce97" },

    {
        "projekt0n/github-nvim-theme",
        commit = "c106c9472154d6b2c74b74565616b877ae8ed31d",
        priority = 1000,
        config = function()
            require("github-theme").setup({
                options = {
                    terminal_colors = false,
                    styles = {
                        comments = "italic",
                        constants = "bold",
                    },
                },
            })
            vim.cmd("colorscheme github_dark_dimmed")
        end,
    },

    -- Show buffers like VS Code tabs
    {
        "akinsho/bufferline.nvim",
        commit = "655133c3b4c3e5e05ec549b9f8cc2894ac6f51b3",
        event = "VeryLazy",
        opts = {
            options = {
                close_command = function(n)
                    Snacks.bufdelete.delete(n, false)
                end,
                right_mouse_command = function(n)
                    Snacks.bufdelete.delete(n, false)
                end,
                diagnostics = "nvim_lsp",
                always_show_bufferline = false,
            },
        },
        config = function(_, opts)
            local buf_line = require("bufferline")
            buf_line.setup(opts)

            -- <alt+1> ... <alt+9> to switch to a buffer
            for i = 1, 9 do
                vim.keymap.set(
                    { "n", "v" },
                    string.format("<A-%s>", i),
                    string.format("<cmd>BufferLineGoToBuffer %s<CR>", i),
                    { noremap = true, silent = true }
                )
            end
        end,
        keys = {
            { "<leader>bp", "<Cmd>BufferLineTogglePin<CR>",   desc = "Toggle buffer-pin" },
            { "<leader>xo", "<Cmd>BufferLineCloseOthers<CR>", desc = "Close other buffers" },
            { "[b",         "<cmd>BufferLineCyclePrev<cr>",   desc = "Prev buffer" },
            { "]b",         "<cmd>BufferLineCycleNext<cr>",   desc = "Next buffer" },
        },
    },

    -- Completely replaces the UI for messages, cmdline and the popupmenu.
    {
        "folke/noice.nvim",
        commit = "7bfd942445fb63089b59f97ca487d605e715f155",
        event = "VeryLazy",
        dependencies = {
            "MunifTanjim/nui.nvim",
        },
        opts = {
            views = {
                cmdline_popup = {
                    position = {
                        row = "98%", -- Above statusline
                        col = "0%",
                    },
                },
            },
            lsp = {
                progress = {
                    throttle = 1000 / 3,
                },
                override = {
                    ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
                    ["vim.lsp.util.stylize_markdown"] = true,
                    ["cmp.entry.get_documentation"] = true,
                },
                hover = {
                    silent = true,
                },
            },
            routes = {
                {
                    -- Show popup message when @recording macros
                    view = "notify",
                    filter = { event = "msg_showmode" },
                },
                {
                    filter = { event = "notify", find = "No information available" },
                    opts = { skip = true },
                },
                {
                    filter = { event = "msg_show", find = "skipping unsupported language" },
                    opts = { skip = true },
                },
                -- Hide noisy lsp messages
                {
                    filter = {
                        event = "lsp",
                        kind = "progress",
                        cond = function(msg)
                            local client = vim.tbl_get(msg.opts, "progress", "client")
                            local title = vim.tbl_get(msg.opts, "progress", "title") or ""
                            if client == "lua_ls" then
                                return title == "Searching in files..." or title == "Diagnosing"
                            end
                            if client == "rust-analyzer" then
                                return title == "Building CrateGraph"
                                    or title == "Roots Scanned"
                                    or title == "Loading proc-macros"
                                    or title == "Building compile-time-deps"
                            end
                        end,
                    },
                    opts = { skip = true },
                },
                {
                    -- Direct some messages to bottom - obove statusline
                    view = "mini",
                    filter = {
                        event = "msg_show",
                        any = {
                            { find = "%d+L, %d+B" },

                            -- When message contains following
                            { find = "yanked" },
                            { find = "fewer lines" },
                            { find = "more lines" },
                            { find = "EasyMotion" },
                            { find = "Target key" },
                            { find = "search hit BOTTOM" },
                            { find = "lines to indent" },
                            { find = "lines indented" },
                            { find = "lines changed" },
                            { find = ">ed" },
                            { find = "<ed" },
                            { find = "The only match" },
                            { find = "DB:" },
                            { find = "cwd:" },
                        },
                    },
                },
            },
            presets = {
                lsp_doc_border = true,
                bottom_search = true,
                command_palette = true,
                long_message_to_split = true,
                inc_rename = true,
            },
        },
    },
}
