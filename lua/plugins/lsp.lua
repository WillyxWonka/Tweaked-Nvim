return {
    "mason-org/mason-lspconfig.nvim",

    lazy = false,

    dependencies = {
        "mason-org/mason.nvim",
        "neovim/nvim-lspconfig",
    },

    config = function()

        -- Register enhanced completion capabilities
        local capabilities =
        require("cmp_nvim_lsp").default_capabilities()

        vim.lsp.config("*", {
            capabilities = capabilities,
        })

        -- ======================================
        -- SERVER CONFIGURATION
        -- ======================================

        vim.lsp.config("lua_ls", {
            settings = {
                Lua = {
                    diagnostics = {
                        globals = { "vim" },
                    },

                    workspace = {
                        checkThirdParty = false,
                    },
                },
            },
        })

        -- ======================================
        -- LSP KEYBINDINGS
        -- ======================================

        vim.api.nvim_create_autocmd("LspAttach", {

            group = vim.api.nvim_create_augroup(
                "TweakedLSP",
                { clear = true }
            ),

            callback = function(event)

                local function map(key, action, description)
                    vim.keymap.set("n", key, action, {
                        buffer = event.buf,
                        desc = description,
                    })
                end

                map("gd", vim.lsp.buf.definition,
                    "Go to definition")

                map("gr", vim.lsp.buf.references,
                    "Find references")

                map("gi", vim.lsp.buf.implementation,
                    "Go to implementation")

                map("K", vim.lsp.buf.hover,
                    "Hover documentation")

                map("<leader>rn", vim.lsp.buf.rename,
                    "Rename symbol")

                map("<leader>ca", vim.lsp.buf.code_action,
                    "Code action")

                map("<leader>d", vim.diagnostic.open_float,
                    "Show diagnostic")

                map("<leader>fm", function()
                    vim.lsp.buf.format({
                        async = true,
                    })
                end, "Format file")

            end,
        })

        -- ======================================
        -- DIAGNOSTICS
        -- ======================================

        vim.diagnostic.config({

            virtual_text = true,

            signs = true,

            underline = true,

            severity_sort = true,

            update_in_insert = false,

            float = {
                border = "rounded",
            },

        })

        -- ======================================
        -- INSTALL AND ENABLE LANGUAGE SERVERS
        -- ======================================

        require("mason-lspconfig").setup({

            ensure_installed = {
                "lua_ls",
                "ts_ls",
                "html",
                "cssls",
                "jsonls",
                "gopls",
                "clangd",
                "clangd",     -- Covers C anvd C++
                "jdtls",      -- Javavv
                "csharp_ls",  -- C# (or use "csharp_ls")
            },

            automatic_enable = true,

        })

    end,
}
