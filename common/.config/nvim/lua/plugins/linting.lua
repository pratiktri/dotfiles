return {
    {
        "mfussenegger/nvim-lint",
        commit = "232133d6aac0863e839abd81260c37da4c03f051",
        lazy = true,
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            local lint = require("lint")

            -- Linters are only required for dynamically typed languages
            lint.linters_by_ft = {
                dockerfile = { "hadolint" },
                markdown = { "markdownlint" },
                python = { "ruff" },
                sql = { "sqruff" },
                yaml = { "yamllint" },
            }

            lint.linters.markdownlint.args = {
                "--config",
                vim.uv.os_homedir() .. "/.config/templates/markdownlint.json",
                "--",
            }

            local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

            vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
                group = lint_augroup,
                callback = function()
                    lint.try_lint()
                    if vim.bo.buftype == "" and vim.bo.filetype ~= "bigfile" then
                        lint.try_lint("codespell")
                    end
                end,
            })
        end,
    },
}
