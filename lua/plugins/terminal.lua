return {
    "akinsho/toggleterm.nvim",

    version = "*",

    opts = {

        size = 15,

        direction = "horizontal",

        shade_terminals = false,

        start_in_insert = true,

        persist_size = true,
        persist_mode = true,

        close_on_exit = false,

        -- Determine which shell to use
        shell = function()
            if vim.fn.has("win32") == 1 then
                if vim.env.MSYSTEM then
                    return vim.o.shell
                end

                return "powershell.exe"
            end

            return vim.o.shell
        end,

    },

    keys = {
        {
            "<leader>tt",
            "<cmd>1ToggleTerm direction=horizontal<CR>",
            desc = "Toggle horizontal terminal",
        },
        {
            "<leader>tf",
            "<cmd>2ToggleTerm direction=float<CR>",
            desc = "Toggle floating terminal",
        },
        {
            "<leader>tv",
            "<cmd>3ToggleTerm direction=vertical size=60<CR>",
            desc = "Toggle vertical terminal",
        },
    },
}
