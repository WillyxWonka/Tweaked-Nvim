return {
    "nvim-telescope/telescope.nvim",

    version = "*",

    dependencies = {
        "nvim-lua/plenary.nvim",
    },

    opts = {

        defaults = {

            layout_strategy = "horizontal",

            layout_config = {
                width = 0.90,
                height = 0.85,
                preview_width = 0.55,
            },

            sorting_strategy = "ascending",

            file_ignore_patterns = {
                "node_modules/",
                "%.git/",
                "target/",
                "dist/",
                "build/",
            },

            prompt_prefix = " > ",
            selection_caret = " > ",

        },

    },

    keys = {

        {
            "<leader>ff",
            "<cmd>Telescope find_files<CR>",
            desc = "Find files",
        },

        {
            "<leader>fg",
            "<cmd>Telescope live_grep<CR>",
            desc = "Search project contents",
        },

        {
            "<leader>fb",
            "<cmd>Telescope buffers<CR>",
            desc = "Find open buffers",
        },

        {
            "<leader>fr",
            "<cmd>Telescope oldfiles<CR>",
            desc = "Recent files",
        },

        {
            "<leader>fh",
            "<cmd>Telescope help_tags<CR>",
            desc = "Search documentation",
        },

        {
            "<leader>fw",
            "<cmd>Telescope grep_string<CR>",
            desc = "Search word under cursor",
        },

    },
}
