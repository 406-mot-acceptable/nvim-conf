-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

-- Editor behavior
opt.relativenumber = true -- Relative line numbers for easier jumping
opt.wrap = false -- Don't wrap lines
opt.scrolloff = 8 -- Keep 8 lines visible above/below cursor
opt.sidescrolloff = 8 -- Keep 8 columns visible left/right of cursor

-- Indentation (adjust per your preference)
opt.tabstop = 2 -- Number of spaces a tab counts for
opt.shiftwidth = 2 -- Number of spaces for autoindent
opt.expandtab = true -- Use spaces instead of tabs
opt.smartindent = true -- Smart autoindenting

-- Search
opt.ignorecase = true -- Ignore case in search
opt.smartcase = true -- Override ignorecase if search contains capitals

-- Split behavior
opt.splitright = true -- Vertical splits go to the right
opt.splitbelow = true -- Horizontal splits go below

-- Backup and undo
opt.swapfile = false -- Disable swap files
opt.backup = false -- Disable backup files
opt.undofile = true -- Enable persistent undo
opt.undodir = os.getenv("HOME") .. "/.vim/undodir" -- Undo directory

-- Performance
opt.updatetime = 250 -- Faster completion
opt.timeoutlen = 300 -- Time to wait for mapped sequence

-- Clipboard
opt.clipboard = "unnamedplus" -- Use system clipboard
