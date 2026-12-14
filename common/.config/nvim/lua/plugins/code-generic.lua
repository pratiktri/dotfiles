return {
    { "tpope/vim-repeat", commit = "65846025c15494983dafe5e3b46c8f88ab2e9635" },

    {
        "folke/todo-comments.nvim",
        commit = "31e3c38ce9b29781e4422fc0322eb0a21f4e8668",
        event = "VimEnter",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = true,
        opts = {
            search = {
                command = "rg",
                args = {
                    "--color=never",
                    "--no-heading",
                    "--with-filename",
                    "--line-number",
                    "--column",
                    "--hidden",     -- adds dotfiles
                    "--glob=!.git", -- exclude .git directory
                    "--glob=!target",
                    "--glob=!node_modules",
                },
            },
            signs = false,
            keywords = {
                HACK = { alt = { "TIP" } },
            },
        },
        keys = {
            {
                "]t",
                function()
                    require("todo-comments").jump_next()
                end,
                desc = "Next todo comment",
            },
            {
                "[t",
                function()
                    require("todo-comments").jump_prev()
                end,
                desc = "Previous todo comment",
            },
            {
                "<leader>df",
                function()
                    Snacks.picker.todo_comments({ keywords = { "FIX", "FIXME", "BUG" } })
                end,
                desc = "FIXME: Tags",
            },
            {
                "<leader>dt",
                function()
                    Snacks.picker.todo_comments({ keywords = { "TODO", "FIX", "FIXME", "BUG" } })
                end,
                desc = "Project TODOs",
            },
            {
                "<leader>dT",
                function()
                    Snacks.picker.todo_comments()
                end,
                desc = "All tags: FIX, NOTE, TIP, TODO, WARN",
            },
        },
    },

    {
        "folke/trouble.nvim",
        commit = "2013559c707ee997a205b29fb21cdde058bb9ad7",
        cmd = "Trouble",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            -- Default: Preview in a split
            preview = {
                type = "split",
                relative = "win",
                position = "right",
                size = 0.6,
            },
            modes = {
                -- Show only the most severe diagnostics; once resolved, less severe will be shown
                project_warnings = {
                    mode = "diagnostics", -- inherit from diagnostics mode
                    filter = function(items)
                        local severity = vim.diagnostic.severity.WARN
                        for _, item in ipairs(items) do
                            severity = math.min(severity, item.severity)
                        end
                        return vim.tbl_filter(function(item)
                            return item.severity == severity
                        end, items)
                    end,
                },

                -- Diagnostics from buffer + Errors from current project
                file_hints = {
                    mode = "diagnostics", -- inherit from diagnostics mode
                    filter = {
                        any = {
                            buf = 0, -- current buffer
                            {
                                severity = vim.diagnostic.severity.INFO,
                                -- limit to files in the current project
                                function(item)
                                    return item.filename:find(vim.uv.cwd(), 1, true)
                                end,
                            },
                        },
                    },
                },
            },
        },
        keys = {
            { "<leader>dd", "<cmd>Trouble file_hints toggle focus=true<cr>",       desc = "Trouble: File Diagnostics" },
            { "<leader>dw", "<cmd>Trouble project_warnings toggle focus=true<cr>", desc = "Trouble: List Project Diagnostics" },
            { "<leader>dq", "<cmd>Trouble quickfix toggle focus=true<cr>",         desc = "Trouble: Quickfix List" },
        },
    },

    {
        "nvimdev/lspsaga.nvim",
        commit = "509a0f9ff1f9f976cdab2744393af4a265dca7d5",
        event = { "FileType" },
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons",
        },
        config = function()
            require("lspsaga").setup({
                keys = {
                    quit = { "q", "<ESC>" },
                },
                code_action = {
                    keys = {
                        quit = { "q", "<ESC>" },
                    },
                },
                ui = {
                    kind = require("config.util").icons.kind_lspsaga,
                    devicon = true,
                    title = true,
                },
                implement = {
                    enable = true,
                    virtual_text = true,
                    sign = true,
                    priority = 100,
                },
                symbol_in_winbar = {
                    enable = true,
                    hide_keyword = true,
                    ignore_patterns = { "%.awk$" },
                },
                lightbulb = { virtual_text = false },
                outline = {
                    auto_preview = false,
                    keys = {
                        quit = { "q", "<ESC>" },
                    },
                },
            })
        end,
    },

    {
        "SmiteshP/nvim-navbuddy",
        commit = "6ad04b7269d6f3f8f6c1aa044af39c23dc3ceaac",
        dependencies = {
            { "SmiteshP/nvim-navic", commit = "455808fd0fae06e6d70fadfd61432275db8f34ce" },
            "MunifTanjim/nui.nvim",
        },
        config = function()
            local navbuddy = require("nvim-navbuddy")

            navbuddy.setup({
                lsp = { auto_attach = true },
                icons = require("config.util").icons.kinds,
                window = {
                    border = "rounded",
                    size = "80%",
                },
                mappings = {
                    -- Default Mappings on the popup
                    --
                    -- ["J"] = actions.move_down(), -- Move focused node down
                    -- ["K"] = actions.move_up(), -- Move focused node up
                    --
                    -- ["r"] = actions.rename(), -- Rename currently focused symbol
                    --
                    -- ["<C-v>"] = actions.vsplit(), -- Open selected node in a vertical split
                    -- ["<C-s>"] = actions.hsplit(), -- Open selected node in a horizontal split
                    --
                    -- ["0"] = actions.root(), -- Move to first panel
                    --
                    -- ["g?"] = actions.help(), -- Open mappings help window
                },
            })
        end,
        keys = {
            {
                "<leader>o",
                function()
                    return require("nvim-navbuddy").open()
                end,
                desc = "Navigate through document symbols",
            },
        },
    },

    -- Treesitter
    {
        "nvim-treesitter/nvim-treesitter",
        commit = "194492ac65136f5ad94e1815624cc8c2c59851c1",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local parsers = {
                "bash",
                "css",
                "dockerfile",
                "go",
                "gotmpl",
                "html",
                "javascript",
                "json5",
                "lua",
                "markdown",
                "markdown_inline",
                "python",
                "regex",
                "rust",
                "scss",
                "sql",
                "svelte",
                "tsx",
                "typescript",
                "vue",
                "yaml",
            }

            local installed = require("nvim-treesitter").get_installed()
            local to_install = vim.tbl_filter(function(p)
                return not vim.tbl_contains(installed, p)
            end, parsers)

            if #to_install > 0 then
                require("nvim-treesitter.install").install(to_install)
            end

            -- Auto-install when opening a new filetype
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("TSAutoInstall", { clear = true }),
                callback = function(args)
                    local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
                    if not lang then
                        return
                    end

                    local ok = pcall(vim.treesitter.language.inspect, lang)
                    if not ok then
                        -- Parser not installed yet, install it
                        require("nvim-treesitter.install").install({ lang })
                    end
                end,
            })

            -- FileType autocmd: wire up highlight + indent for every treesitter-capable buffer
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("TSEnable", { clear = true }),
                callback = function(args)
                    local buf = args.buf
                    -- start() returns false if no parser is available, pcall catches missing parsers
                    if pcall(vim.treesitter.start, buf) then
                        -- Treesitter-based indentation, only where the language ships an indents query
                        local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
                        if lang and vim.treesitter.query.get(lang, "indents") then
                            vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                        end
                    end
                end,
            })

            -- Incremental selection is NATIVE in 0.12 (no plugin config)
            -- 0.12 defaults:
            -- v:
            --      an (expand out)
            --      in (shrink in)
            --      ]n (next sibling)
            --      [n (previous sibling)
        end,
    },

    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        commit = "5c7b0263797dfd1bd6202f2b219f3b53a80b2187",
        branch = "main",
        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = {
                    lookahead = true,
                },
                move = {
                    set_jumps = true,
                },
            })

            -- Loops on `o` like `]o`: 0.13 has builtin `al`/`il`; `as` stays the builtin sentence
            local select = require("nvim-treesitter-textobjects.select")
            local select_maps = {
                aa = { "@parameter.outer", "Select around the parameter" },
                ia = { "@parameter.inner", "Select inside the parameter" },
                af = { "@function.outer", "Select around the function" },
                ["if"] = { "@function.inner", "Select inside of the function" },
                ac = { "@class.outer", "Select around the class" },
                ic = { "@class.inner", "Select inside of the class" },
                ao = { "@loop.outer", "Select around the loop" },
                io = { "@loop.inner", "Select inside of the loop" },
            }
            for lhs, map in pairs(select_maps) do
                vim.keymap.set({ "x", "o" }, lhs, function()
                    select.select_textobject(map[1], "textobjects")
                end, { desc = map[2] })
            end

            local move = require("nvim-treesitter-textobjects.move")

            -- goto_next_start
            vim.keymap.set({ "n", "x", "o" }, "]f", function()
                move.goto_next_start("@function.outer", "textobjects")
            end, { desc = "Goto next function start" })
            vim.keymap.set({ "n", "x", "o" }, "]o", function()
                move.goto_next_start({ "@loop.inner", "@loop.outer" }, "textobjects")
            end, { desc = "Goto next loop start" })
            vim.keymap.set({ "n", "x", "o" }, "]a", function()
                move.goto_next_start("@parameter.inner", "textobjects")
            end, { desc = "Goto next parameter" })

            -- goto_next_end
            vim.keymap.set({ "n", "x", "o" }, "]F", function()
                move.goto_next_end("@function.outer", "textobjects")
            end, { desc = "Goto next function end" })
            vim.keymap.set({ "n", "x", "o" }, "]C", function()
                move.goto_next_end("@class.outer", "textobjects")
            end, { desc = "Goto next class end" })
            vim.keymap.set({ "n", "x", "o" }, "]O", function()
                move.goto_next_end({ "@loop.inner", "@loop.outer" }, "textobjects")
            end, { desc = "Goto next loop end" })

            -- goto_previous_start
            vim.keymap.set({ "n", "x", "o" }, "[f", function()
                move.goto_previous_start("@function.outer", "textobjects")
            end, { desc = "Goto previous function start" })
            vim.keymap.set({ "n", "x", "o" }, "[o", function()
                move.goto_previous_start({ "@loop.inner", "@loop.outer" }, "textobjects")
            end, { desc = "Goto previous loop start" })
            vim.keymap.set({ "n", "x", "o" }, "[a", function()
                move.goto_previous_start("@parameter.inner", "textobjects")
            end, { desc = "Goto previous parameter" })

            -- goto_previous_end
            vim.keymap.set({ "n", "x", "o" }, "[F", function()
                move.goto_previous_end("@function.outer", "textobjects")
            end, { desc = "Goto previous function end" })
            vim.keymap.set({ "n", "x", "o" }, "[C", function()
                move.goto_previous_end("@class.outer", "textobjects")
            end, { desc = "Goto previous class end" })
            vim.keymap.set({ "n", "x", "o" }, "[O", function()
                move.goto_previous_end({ "@loop.inner", "@loop.outer" }, "textobjects")
            end, { desc = "Goto previous loop end" })
        end,
    },
}
