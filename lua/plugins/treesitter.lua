return {
    "nvim-treesitter/nvim-treesitter",

    branch = "main",

    lazy = false,

    build = ":TSUpdate",

    config = function()

        require("nvim-treesitter").setup({})

        vim.api.nvim_create_autocmd("FileType", {

            group = vim.api.nvim_create_augroup(
                "TweakedTreesitter",
                { clear = true }
            ),

            pattern = {
                "lua",
                "javascript",
                "javascriptreact",
                "typescript",
                "typescriptreact",
                "html",
                "css",
                "json",
                "go",
                "gomod",
                "c",
                "cpp",
                "cs",
                "java",
                "python",
                "sh",
                "markdown",
            },

            callback = function(event)
                pcall(vim.treesitter.start, event.buf)
            end,

        })

    end,
}
