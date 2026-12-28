local opt = vim.opt
-- Disable built-in file explorer (netrw)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.smartindent = true

-- Appearance
opt.termguicolors = true
opt.cursorline = true
opt.wrap = true
opt.linebreak = true
opt.breakindent = true
opt.signcolumn = "yes"

--Cursor
opt.guicursor:append("a:Cursor")

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Navigation
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.mouse = "a"

-- Clipboard
opt.clipboard = "unnamedplus"

-- Window behavior
opt.splitright = true
opt.splitbelow = true

-- Persistent undo history
opt.undofile = true

-- Timing
opt.updatetime = 250
opt.timeoutlen = 400

-- Git Bash shell configuration **Very gpt, its so that i can open vim on all OS types. bash goes through env.mystem- that will make more sense when you look at the code in the LSP entry point
if vim.fn.has("win32") == 1 and vim.env.MSYSTEM then
    vim.o.shell = [["C:/Program Files/Git/usr/bin/bash.exe"]]
    vim.o.shellcmdflag = "-c"
    vim.o.shellquote = ""
    vim.o.shellxquote = ""
end
