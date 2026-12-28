-- Useful commands              |       Command Purpose

--:Inspect	                            Identify highlighting under the cursor
--:InspectTree	                        Explore the parsed syntax tree
--:highlight	                        Display highlight definitions
--:highlight Normal                     Inspect a specific group
--:help highlight-groups	            Native highlight reference
--:help treesitter-highlight-groups	    Tree-sitter reference
--:help lsp-semantic-highlight	        LSP semantic reference
--:help nvim-tree-highlight	            Explorer highlight reference
--



--
--return {
--
--    "rose-pine/neovim",
--
--    name = "rose-pine",
--
--    lazy = false,
--
--    priority = 1000,
--
--    config = function()
--
--        require("rose-pine").setup({
--
--            --variant = "main",
--            variant = "moon",
--
--            styles = {
--                italic = false,
--                transparency = false,
--            },
--
--        })
--
--        vim.cmd.colorscheme("rose-pine")
--
--    end,
--
--}

return {
    "WillyxWonka/Tweaked-Color-Scheme",
    lazy = false,
    priority = 1000,

    config = function()
        vim.cmd.colorscheme("Tweaked_Dark_Creme")
    end,
} 

-- return {
--     dir = "D:/NvimColorSchemes/Tweaked-Color-Scheme",
--
--
--     lazy = false,
--     priority = 1000,
--
--     config = function()
--         vim.cmd.colorscheme("Tweaked_Dark_Creme")
--     end,
-- }
