

-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = " "



vim.keymap.set("n", "<leader>pv", vim.cmd.Ex, { desc = "short for explore | displays the directory of the file" })

local map = vim.keymap.set

-- Save and quit
map("n", "<leader>w", "<cmd>w<CR>")
map("n", "<leader>q", "<cmd>q<CR>")

-- Clear search highlighting
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Navigate split windows
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Navigate split windows (Ctrl + Arrow keys)
map("n", "<C-Left>", "<C-w>h")
map("n", "<C-Down>", "<C-w>j")
map("n", "<C-Up>", "<C-w>k")
map("n", "<C-Right>", "<C-w>l")

-- Create split windows
map("n", "<leader>sv", "<cmd>vsplit<CR>")
map("n", "<leader>sh", "<cmd>split<CR>")

-- Navigate buffers
map("n", "<S-Right>", "<cmd>bnext<CR>")
map("n", "<S-Left>", "<cmd>bprevious<CR>")

-- Save and quit
map("n", "<leader>w", "<cmd>w<CR>")
map("n", "<leader>q", "<cmd>q<CR>")

-- Clear search highlighting
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- ==========================================
-- TERMINAL NAVIGATION
-- ==========================================

-- Navigate split windows
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Navigate split windows (Ctrl + Arrow keys)
map("n", "<C-Left>", "<C-w>h")
map("n", "<C-Down>", "<C-w>j")
map("n", "<C-Up>", "<C-w>k")
map("n", "<C-Right>", "<C-w>l")

-- Create split windows
map("n", "<leader>sv", "<cmd>vsplit<CR>")
map("n", "<leader>sh", "<cmd>split<CR>")

-- Navigate buffers
map("n", "<S-Right>", "<cmd>bnext<CR>")
map("n", "<S-Left>", "<cmd>bprevious<CR>")

--Navigate Lines *Personal*--
map({ "n", "v" }, "00", "$", { desc = "Jump to end of line" })

-- Exit terminal mode
map("t", "<Esc><Esc>", [[<C-\><C-n>]])



-- Keep visual selection when indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Keep visual selection when indenting
map("v", "<", "<gv")
map("v", ">", ">gv")



-- Normal mode: unindent current line
map("n", "<S-Tab>", "<<", { desc = "Unindent line" })

-- Visual mode: unindent selected block and keep selection
map("v", "<S-Tab>", "<gv", { desc = "Unindent selection" })

-- Insert mode: unindent current line
map("i", "<S-Tab>", "<C-d>", { desc = "Unindent line" })


-- Undo while in insert
map("i", "<C-z>", "<C-o>u",  { desc = 'Undo in insert mode like common computer hot keys' })
