return {
    "akinsho/bufferline.nvim",

    version = "*",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
        "nvim-mini/mini.bufremove",

    },


    opts = {

        options = {

            mode = "buffers",

            separator_style = "thin",

            diagnostics = "nvim_lsp",

            show_buffer_close_icons = true,
            show_close_icon = false,
            always_show_bufferline = true,

            offsets = {
                {
                    filetype = "NvimTree",
                    text = "File Explorer",
                    text_align = "left",
                    separator = true,
                },
            },

        },

    },

    keys = {
        {
            "<S-Right>",
            "<cmd>BufferLineCycleNext<CR>",
            desc = "Next buffer",
        },
        {
            "<S-Left>",
            "<cmd>BufferLineCyclePrev<CR>",
            desc = "Previous buffer",
        },
        {
            "<leader>bn",
            "<cmd>BufferLineCycleNext<CR>",
            desc = "Next buffer",
        },
        {
            "<leader>bp",
            "<cmd>BufferLineCyclePrev<CR>",
            desc = "Previous buffer",
        },
        -- Delete buffer while preserving window
        {
            "<leader>bd",

            function()
                require("mini.bufremove").delete(0, false)
            end,

            desc = "Close current buffer",
        },
    },
}
