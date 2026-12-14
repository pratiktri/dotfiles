return {
    -- Better fugitive: neogit
    {
        "NeogitOrg/neogit",
        commit = "cfc6900807fdd7b0da77dfdb4ecba8a3cb06ed9e",
        dependencies = {
            { "nvim-lua/plenary.nvim", commit = "74b06c6c75e4eeb3108ec01852001636d85a932b" },
            { "sindrets/diffview.nvim", commit = "4516612fe98ff56ae0415a259ff6361a89419b0a" },
        },
        config = function()
            local neogit = require("neogit")

            neogit.setup({
                graph_style = "kitty",
                process_spinner = true,
                treesitter_diff_highlight = true,
                word_diff_highlight = true,
            })
        end,
        keys = {
            { "<leader>gg", "<cmd>Neogit<cr>", desc = "Git: Open Neogit", mode = { "n" } },
            { "<leader>gl", "<cmd>Neogit log<cr>", desc = "Git: Neogit log graph", mode = { "n" } },
        },
    },

    -- Adds git related signs to the gutter, as well as utilities for managing changes
    {
        "lewis6991/gitsigns.nvim",
        commit = "18afa45c4ca6dc8aaf6dacaca7559fc5c290cb48",
        opts = {
            -- See `:help gitsigns.txt`
            signs = {
                add = { text = "+" },
                change = { text = "~" },
                delete = { text = "—" },
                topdelete = { text = "—" },
                changedelete = { text = "~" },
                untracked = { text = "┆" },
            },
            attach_to_untracked = true,
            current_line_blame = true, -- Show git line blame-line by default
            current_line_blame_opts = {
                virt_text_opt = "right_align",
                ignore_whitespace = true,
            },
            current_line_blame_formatter = "<author>, <author_time:%R>, <summary>",
            on_attach = function(bufnr)
                local gs = require("gitsigns")

                local function map(mode, l, r, opts)
                    opts = opts or {}
                    opts.buffer = bufnr
                    vim.keymap.set(mode, l, r, opts)
                end

                -- Text object
                map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", { desc = "Git: Visual select hunk" })

                map({ "n", "v" }, "]c", function()
                    if vim.wo.diff then
                        vim.cmd.normal({ "]c", bang = true })
                    else
                        gs.nav_hunk("next")
                    end
                end, { desc = "Next Git hunk" })

                map({ "n", "v" }, "[c", function()
                    if vim.wo.diff then
                        vim.cmd.normal({ "[c", bang = true })
                    else
                        gs.nav_hunk("prev")
                    end
                end, { desc = "Previous Git hunk" })

                map("n", "<leader>gQ", function()
                    gs.setqflist("all", { open = false })
                end, { desc = "Git: Project Hunks to quickfix list" })

                map("n", "<leader>gd", function()
                    gs.diffthis("~1")
                end, { desc = "git: Diff the file against last commit" })

                map("n", "<leader>gr", gs.reset_hunk, { desc = "Git: Reset hunk" })
                map("n", "<leader>gp", gs.preview_hunk, { desc = "Git: Preview hunk" })
                map("n", "<leader>gs", gs.stage_hunk, { desc = "Git: Toggle Stage-Hunk" })

                map("n", "<leader>gB", gs.toggle_current_line_blame, { desc = "Git: Toggle virtual blame-line" })
            end,
        },
    },
}
