return {
    "hrsh7th/nvim-cmp",

    lazy = false,

    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",

        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "rafamadriz/friendly-snippets",
    },

    config = function()

        local cmp = require("cmp")
        local luasnip = require("luasnip")

        -- Load predefined snippets
        require("luasnip.loaders.from_vscode").lazy_load()

        cmp.setup({

            -- Snippet expansion
            snippet = {
                expand = function(args)
                    luasnip.lsp_expand(args.body)
                end,
            },

            -- Appearance
            window = {
                completion = cmp.config.window.bordered(),
                documentation = cmp.config.window.bordered(),
            },

            -- Do not automatically select a suggestion
            preselect = cmp.PreselectMode.None,

            completion = {
                completeopt = "menu,menuone,noselect",
            },

            -- Keybindings
            mapping = cmp.mapping.preset.insert({

                ["<C-Space>"] = cmp.mapping.complete(),

                ["<C-n>"] = cmp.mapping.select_next_item(),
                ["<C-p>"] = cmp.mapping.select_prev_item(),

                ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                ["<C-f>"] = cmp.mapping.scroll_docs(4),

                ["<C-e>"] = cmp.mapping.abort(),

                ["<CR>"] = cmp.mapping.confirm({
                    select = false,
                }),

                ["<Tab>"] = cmp.mapping(function(fallback)

                    if cmp.visible() then
                        cmp.select_next_item()

                    elseif luasnip.expand_or_jumpable() then
                        luasnip.expand_or_jump()

                    else
                        fallback()
                    end

                end, { "i", "s" }),

                ["<S-Tab>"] = cmp.mapping(function(fallback)

                    if cmp.visible() then
                        cmp.select_prev_item()

                    elseif luasnip.jumpable(-1) then
                        luasnip.jump(-1)

                    else
                        fallback()
                    end

                end, { "i", "s" }),

            }),

            -- Completion sources
            sources = cmp.config.sources({

                { name = "nvim_lsp" },
                { name = "luasnip" },
                { name = "path" },

            }, {

                { name = "buffer" },

            }),

            -- Show where suggestions come from
            formatting = {
                format = function(entry, item)

                    item.menu = ({
                        nvim_lsp = "[LSP]",
                        luasnip = "[Snippet]",
                        buffer = "[Buffer]",
                        path = "[Path]",
                    })[entry.source.name]

                    return item

                end,
            },

        })

    end,
}
