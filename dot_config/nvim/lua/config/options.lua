-- Options
local opt = vim.opt

-- General
opt.mouse = "a"                               -- Enable mouse support
opt.clipboard = "unnamedplus"                 -- Use system clipboard
opt.swapfile = false                          -- Disable swap files
opt.completeopt = "menuone,noinsert,noselect" -- Better completion

-- UI
opt.number = true                  -- Show line numbers
opt.relativenumber = true          -- Show relative line numbers
opt.cursorline = true              -- Highlight current line
opt.signcolumn = "yes"             -- Always show sign column
opt.wrap = false                   -- Don't wrap lines
opt.scrolloff = 8                  -- Keep 8 lines above/below cursor
opt.sidescrolloff = 8              -- Keep 8 columns left/right of cursor
opt.pumheight = 10                 -- Popup menu height
opt.cmdheight = 1                  -- Command line height
opt.showmode = false               -- Don't show mode (statusline handles it)
opt.conceallevel = 0               -- Don't hide concealed text
opt.fileencoding = "utf-8"         -- File encoding
opt.termguicolors = true           -- Enable 24-bit RGB colors
opt.laststatus = 3                 -- Global statusline

-- Search
opt.hlsearch = true                -- Highlight search results
opt.incsearch = true               -- Show search matches as you type
opt.ignorecase = true              -- Ignore case when searching
opt.smartcase = true               -- Smart case sensitivity

-- Indentation
opt.tabstop = 4                    -- Number of spaces per tab
opt.softtabstop = 4                -- Number of spaces per tab in insert mode
opt.shiftwidth = 4                 -- Number of spaces for indentation
opt.expandtab = true               -- Convert tabs to spaces
opt.smartindent = true             -- Smart indentation
opt.autoindent = true              -- Auto indentation

-- Folding (using treesitter when available)
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99                 -- Don't fold by default

-- Splits
opt.splitbelow = true              -- Horizontal splits go below
opt.splitright = true              -- Vertical splits go right

-- Performance
opt.updatetime = 250               -- Faster completion
opt.timeoutlen = 300               -- Faster key sequence completion
opt.undofile = true                -- Persistent undo
opt.backup = false                 -- Don't create backup files
opt.writebackup = false            -- Don't create backup files

-- Spelling
opt.spell = false                  -- Disable spell checking by default
opt.spelllang = "en_us"            -- Spell checking language

-- Diff
opt.diffopt:append("vertical")     -- Vertical diffs

-- Wildmenu
opt.wildmenu = true                -- Enhanced command line completion
opt.wildmode = "longest:full,full" -- Command line completion mode

-- Disable some default plugins we don't need
vim.g.loaded_gzip = 1
vim.g.loaded_zip = 1
vim.g.loaded_zipPlugin = 1
vim.g.loaded_tar = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_getscript = 1
vim.g.loaded_getscriptPlugin = 1
vim.g.loaded_vimball = 1
vim.g.loaded_vimballPlugin = 1
vim.g.loaded_2html_plugin = 1
vim.g.loaded_logiPat = 1
vim.g.loaded_rrhelper = 1
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_netrwSettings = 1
vim.g.loaded_netrwFileHandlers = 1
