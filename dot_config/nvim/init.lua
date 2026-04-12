-- Set leader keys early
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Configuration modules
require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.plugins")
