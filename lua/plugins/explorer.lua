return {
    "nvim-tree/nvim-tree.lua",

    lazy = false,

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    opts = {

        view = {
            width = 32,
            side = "left",
        },

        renderer = {
            group_empty = true,

            indent_markers = {
                enable = true,
            },
        },

        filters = {
            dotfiles = false,
        },

        git = {
            enable = true,
        },

        update_focused_file = {
            enable = true,
        },

    },

    --KEY MAPPINGS!
    
    keys = {
        {
            "<leader>e",
            "<cmd>NvimTreeToggle<CR>",
            desc = "Toggle file explorer",
        },
        {
            "<leader>ef",
            "<cmd>NvimTreeFindFile<CR>",
            desc = "Find current file in explorer",
        },
    },
}
