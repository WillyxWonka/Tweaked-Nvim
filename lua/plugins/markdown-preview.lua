return {
    "sammaji/markdown-preview.nvim",

    ft = { "markdown" },

    cmd = {
        "MarkdownPreview",
        "MarkdownPreviewStop",
        "MarkdownPreviewToggle",
    },

    opts = {
        theme = "dark",
    },

    keys = {
        {
            "<leader>mp",
            "<cmd>MarkdownPreviewToggle<CR>",
            desc = "Toggle Markdown browser preview",
            ft = "markdown",
        },
    },
}
