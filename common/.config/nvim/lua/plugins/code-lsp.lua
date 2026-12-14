return {
    {
        "neovim/nvim-lspconfig",
        commit = "6b6f65de414c5e5962ce4f68e2a73bb4affcf334",
        dependencies = {
            {
                "mason-org/mason.nvim",
                commit = "2a6940af80375532e5e9e7c1f2fc6319a1b7a69d",
                config = true,
                opts = { PATH = "append" },
            },
            "saghen/blink.cmp",
        },
        config = function()
            vim.lsp.config("*", {
                capabilities = vim.tbl_deep_extend(
                    "force",
                    vim.lsp.protocol.make_client_capabilities(),
                    -- Lets servers update imports when Snacks.rename moves a file
                    { workspace = { fileOperations = { willRename = true, didRename = true } } },
                    require("blink.cmp").get_lsp_capabilities(),
                    { textDocument = { semanticTokens = { multilineTokenSupport = true } } }
                ),
            })
        end,
    },

    -- Rust
    {
        "mrcjkb/rustaceanvim",
        commit = "f69c85a955b9a83d495e3dc8d43adb6364a0b765", -- v8.0.5
        ft = { "toml", "rust" },
        lazy = false,
        init = function()
            vim.g.rustaceanvim = {
                server = {
                    -- Keymaps in ../../after/ftplugin/rust.lua

                    -- LSP configuration
                    default_settings = {
                        ["rust-analyzer"] = {
                            cargo = {
                                allFeatures = true,
                                buildScripts = { enable = true },
                            },
                            checkOnSave = true,
                            diagnostics = {
                                enable = true,
                                experimental = { enable = true },
                            },
                            completion = {
                                callable = { snippets = "fill_arguments" },
                                postfix = { enable = true },
                                autoimport = { enable = true },
                            },
                            lens = {
                                enable = true,
                                implementations = { enable = true },
                                run = { enable = false },
                            },
                            inlayHints = {
                                bindingModeHints = { enable = false },
                                chainingHints = { enable = true },
                                closingBraceHints = { enable = true, minLines = 25 },
                                closureReturnTypeHints = { enable = "never" },
                                lifetimeElisionHints = { enable = "never", useParameterNames = false },
                                maxLength = 25,
                                parameterHints = { enable = true },
                                reborrowHints = { enable = "never" },
                                renderColons = true,
                                typeHints = {
                                    enable = true,
                                    hideClosureInitialization = false,
                                    hideNamedConstructor = false,
                                },
                            },
                            procMacro = {
                                -- WARN: This a major attack surface. But, what can you do...
                                enable = true,
                                ignored = {
                                    ["async-trait"] = { "async_trait" },
                                    ["napi-derive"] = { "napi" },
                                    ["async-recursion"] = { "async_recursion" },
                                },
                            },
                            files = {
                                excludeDirs = { ".direnv", ".git", ".github", ".gitlab", "bin", "node_modules", "target", "venv", ".venv" },
                            },
                        },
                    },
                },
                dap = {
                    adapter = {
                        type = "executable",
                        command = "codelldb",
                        name = "codelldb",
                    },
                },
            }
        end,
    },
    {
        "saecki/crates.nvim",
        commit = "afcd1cc3eeceb5783676fc8464389b9216a29d05", -- v0.7.1, the `stable` tag
        event = { "BufRead Cargo.toml" },
        opts = {
            completion = {
                crates = {
                    enabled = true,
                },
            },
            lsp = {
                enabled = true,
                actions = true,
                completion = true,
                hover = true,
            },
        },
    },

    -- Javascript/Typescript/React/Vue
    --
    -- Automatically add closing tags for HTML and JSX
    {
        "windwp/nvim-ts-autotag",
        commit = "d7220b55e16ed3c04e88086256def5d282429493",
        config = function()
            require("nvim-ts-autotag").setup()
        end,
    },
}
