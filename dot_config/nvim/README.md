# Neovim Configuration

Yet another Neovim configuration after Neovim 0.12 release.

## Features

### Core functionalities

| Tool                | Description                                             |
|---------------------|---------------------------------------------------------|
| vim.pack (built-in) | Plugin management using Neovim's native package system  |
| Mason               | LSP server, DAP server, linter, and formatter installer |
| nvim-cmp            | Auto-completion engine with multiple sources            |
| GitHub Copilot      | AI-powered code completion and suggestions              |
| Telescope           | Fuzzy finder for files, live grep, buffers, and more    |
| Gitsigns            | Git integration with signs, hunks, and blame            |
| nvim-tree           | File explorer with tree view and operations             |
| TreeSitter          | Advanced syntax highlighting and code understanding     |
| Lualine             | Fast and customizable statusline                        |
| nvim-autopairs      | Automatic bracket, quote, and tag pairing               |
| Comment.nvim        | Easy and smart commenting for any filetype              |
| which-key           | Popup showing keybindings and their descriptions        |

##  Installation
The configuration will automatically install plugins on the first run. Simply:
1. Start Neovim: `nvim`
2. Wait for plugins to install
3. Restart Neovim with `:restart`
4. Run `:checkhealth` to verify everything is working

##  Key Mappings
Key mappings are available in `lua/config/keymaps.lua`.
They can also be checked with `which-key` by pressing.

### Theme Switching
To change the colorscheme, run `:ColorScheme` in Neovim.
To change the default theme, edit `default_theme` in `lua/config/colorscheme.lua`
