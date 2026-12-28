-- ==========================================
-- Plugin manager initialization
-- ==========================================

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Install lazy.nvim if it does not exist
if not vim.uv.fs_stat(lazypath) then

    local output = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })

    if vim.v.shell_error ~= 0 then
        error("Failed to install lazy.nvim:\n" .. output)
    end

end

-- Make lazy.nvim accessible to Neovim
vim.opt.rtp:prepend(lazypath)

-- Initialize the plugin manager
require("lazy").setup({
    
    -- this will auto import all plugins in the directory named here which is 
    -- convenientally named plugins!
    spec = {
        { import = "plugins" },
    },

    checker = {
        enabled = false,
    },

})
