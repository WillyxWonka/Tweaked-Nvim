return {
    "lewis6991/gitsigns.nvim",

    opts = {

        signs = {
            add          = { text = "│" },
            change       = { text = "│" },
            delete       = { text = "_" },
            topdelete    = { text = "‾" },
            changedelete = { text = "~" },
            untracked    = { text = "┆" },
        },

        signcolumn = true,

        numhl = false,
        linehl = false,

        current_line_blame = false,

        current_line_blame_opts = {
            virt_text = true,
            virt_text_pos = "eol",
            delay = 500,
        },

        on_attach = function(bufnr)

            local gs = require("gitsigns")

            local function map(key, action, desc)
                vim.keymap.set("n", key, action, {
                    buffer = bufnr,
                    desc = desc,
                })
            end

            -- Navigate Git changes
            map("]h", function()
                gs.nav_hunk("next")
            end, "Next Git hunk")

            map("[h", function()
                gs.nav_hunk("prev")
            end, "Previous Git hunk")

            -- Inspect changes
            map("<leader>gp", gs.preview_hunk,
                "Preview Git hunk")

            map("<leader>gb", gs.toggle_current_line_blame,
                "Toggle Git blame")

            map("<leader>gd", gs.diffthis,
                "Compare Git changes")

            -- Stage and reset changes
            map("<leader>gs", gs.stage_hunk,
                "Toggle staging of Git hunk")

            map("<leader>gr", gs.reset_hunk,
                "Reset Git hunk")

        end,
    },
}
