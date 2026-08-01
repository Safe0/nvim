return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "saghen/blink.cmp",
        "b0o/schemastore.nvim",
    },
    config = function()
        local lspconfig = require("lspconfig")
        local capabilities = require("blink.cmp").get_lsp_capabilities()
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, {
            desc = "LSP: rename symbol",
        })

        lspconfig.lua_ls.setup({
            capabilities = capabilities,
            settings = {
                Lua = {
                    diagnostics = {
                        globals = { "vim" },
                    },
                },
            },
        })

        lspconfig.jsonls.setup({
            capabilities = capabilities,
            settings = {
                json = {
                    schemas = require("schemastore").json.schemas(),
                    validate = { enable = true },
                },
            },
        })

        lspconfig.ts_ls.setup({
            capabilities = capabilities,
            on_attach = function(client, bufnr)
                client.server_capabilities.documentFormattingProvider = false

                -- Add missing import (contextuel)
                vim.keymap.set(
                    "n",
                    "<leader>ai",
                    function()
                        vim.lsp.buf.code_action({
                            apply = true,
                            filter = function(action)
                                return action.kind
                                    and action.kind:match("^quickfix")
                                    and action.title
                                    and action.title:lower():match("import")
                            end,
                        })
                    end,
                    { buffer = bufnr, desc = "TS: add missing import" }
                )

                -- Organize imports (global)
                vim.keymap.set(
                    "n",
                    "<leader>oi",
                    function()
                        vim.lsp.buf.code_action({
                            apply = true,
                            context = { only = { "source.organizeImports" } },
                        })
                    end,
                    { buffer = bufnr, desc = "TS: organize imports" }
                )
            end,
        })

        lspconfig.eslint.setup({
            on_attach = function(client, bufnr)
                client.server_capabilities.documentFormattingProvider = false

                vim.api.nvim_create_autocmd("BufWritePre", {
                    buffer = bufnr,
                    callback = function()
                        vim.lsp.buf.code_action({
                            apply = true,
                            context = {
                                only = { "source.fixAll.eslint" },
                            },
                        })
                    end,
                })
            end,
        })
    end,
}

