return {
    "OXY2DEV/markview.nvim",

    lazy = false,

    opts = {

        -- Prevent hexadecimal colors from being
        -- interpreted as Markdown hashtags.
        markdown_inline = {
            tags = {
                enable = false,
            },
        },

        html = {
            enable = true,

            container_elements = {
                enable = true,

                ["^span$"] = {
                    on_opening_tag = { conceal = "" },
                    on_closing_tag = { conceal = "" },

                    on_node = function(tag)

                        local opening = tag.opening_tag.text

                        local named_colors = {
                            red = "#FF0000",
                            green = "#008000",
                            blue = "#0000FF",
                            yellow = "#FFFF00",
                            white = "#FFFFFF",
                        }

                        -- Extract hexadecimal colors.
                        local color = opening:match(
                            "color:%s*(#%x%x%x%x%x%x)"
                        )

                        -- Fall back to named colors.
                        if not color then
                            local name = opening:match(
                                "color:%s*(%a+)"
                            )

                            if name then
                                color = named_colors[name:lower()]
                            end
                        end

                        if color then
                            local group = "CustomHTML" .. color:sub(2)

                            vim.api.nvim_set_hl(0, group, {
                                fg = color,
                            })

                            return {
                                hl_group = group,
                                priority = 250,
                            }
                        end

                        return {}
                    end,
                },

                ["^small$"] = {
                    on_opening_tag = { conceal = "" },
                    on_closing_tag = { conceal = "" },
                },
            },
        },
    },

    keys = {
        {
            "<leader>mv",
            "<cmd>Markview toggle<CR>",
            desc = "Toggle Markdown rendering",
        },
        {
            "<leader>mp",
            "<cmd>Markview splitToggle<CR>",
            desc = "Toggle Markdown split preview",
        },
    },
}
