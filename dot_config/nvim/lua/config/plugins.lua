-- Plugins
local M = {}

local function install_plugin(url, name, branch)
  local install_path = vim.fn.stdpath("data") .. "/site/pack/plugins/start/" .. name
  if not vim.loop.fs_stat(install_path) then
    print("Installing " .. name .. "...")

    vim.fn.mkdir(vim.fn.fnamemodify(install_path, ":h"), "p")

    local cmd = { "git", "clone", "--depth=1" }
    if branch then
      table.insert(cmd, "--branch")
      table.insert(cmd, branch)
    end
    table.insert(cmd, url)
    table.insert(cmd, install_path)

    local result = vim.fn.system(cmd)
    local exit_code = vim.v.shell_error

    if exit_code == 0 then
      print("✓ Installed " .. name)
      return true
    else
      print("✗ Failed to install " .. name .. ": " .. result)
      return false
    end
  end
  return false
end

local function update_plugin(name)
  local plugin_path = vim.fn.stdpath("data") .. "/site/pack/plugins/start/" .. name
  if vim.loop.fs_stat(plugin_path) then
    print("Updating " .. name .. "...")
    vim.fn.system({ "git", "-C", plugin_path, "pull" })
    print("Updated " .. name)
  end
end

local plugins = {
  -- Colorschemes
  {
    url = "https://github.com/folke/tokyonight.nvim",
    name = "tokyonight.nvim",
  },

  {
    url = "https://github.com/EdenEast/nightfox.nvim",
    name = "nightfox.nvim",
    config = function()
      require("config.colorscheme")
    end
  },

  -- Treesitter
  {
    url = "https://github.com/nvim-treesitter/nvim-treesitter",
    name = "nvim-treesitter",
    config = function()
      require("plugins.treesitter")
    end
  },

  -- LSP
  {
    url = "https://github.com/williamboman/mason.nvim",
    name = "mason.nvim",
    config = function()
      require("plugins.lsp")
    end
  },

  -- Mason
  {
    url = "https://github.com/williamboman/mason-lspconfig.nvim",
    name = "mason-lspconfig.nvim",
  },

  -- Completion
  {
    url = "https://github.com/hrsh7th/nvim-cmp",
    name = "nvim-cmp",
    config = function()
      require("plugins.completion")
    end
  },

  -- Completion sources
  {
    url = "https://github.com/hrsh7th/cmp-nvim-lsp",
    name = "cmp-nvim-lsp",
  },

  {
    url = "https://github.com/hrsh7th/cmp-buffer",
    name = "cmp-buffer",
  },

  {
    url = "https://github.com/hrsh7th/cmp-path",
    name = "cmp-path",
  },

  {
    url = "https://github.com/hrsh7th/cmp-cmdline",
    name = "cmp-cmdline",
  },

  -- Snippets
  {
    url = "https://github.com/L3MON4D3/LuaSnip",
    name = "LuaSnip",
  },

  {
    url = "https://github.com/saadparwaiz1/cmp_luasnip",
    name = "cmp_luasnip",
  },

  -- Telescope
  {
    url = "https://github.com/nvim-telescope/telescope.nvim",
    name = "telescope.nvim",
    config = function()
      require("plugins.telescope")
    end
  },

  -- Plenary
  {
    url = "https://github.com/nvim-lua/plenary.nvim",
    name = "plenary.nvim",
  },

  -- File explorer
  {
    url = "https://github.com/nvim-tree/nvim-tree.lua",
    name = "nvim-tree.lua",
    config = function()
      require("plugins.nvim-tree")
    end
  },

  -- Icons
  {
    url = "https://github.com/nvim-tree/nvim-web-devicons",
    name = "nvim-web-devicons",
  },

  -- Statusline
  {
    url = "https://github.com/nvim-lualine/lualine.nvim",
    name = "lualine.nvim",
    config = function()
      require("plugins.lualine")
    end
  },

  -- Git integration
  {
    url = "https://github.com/lewis6991/gitsigns.nvim",
    name = "gitsigns.nvim",
    config = function()
      require("plugins.gitsigns")
    end
  },

  -- Auto pairs
  {
    url = "https://github.com/windwp/nvim-autopairs",
    name = "nvim-autopairs",
    config = function()
      require("plugins.autopairs")
    end
  },

  -- Comments
  {
    url = "https://github.com/numToStr/Comment.nvim",
    name = "Comment.nvim",
    config = function()
      require("Comment").setup()
    end
  },

  -- Which-key
  {
    url = "https://github.com/folke/which-key.nvim",
    name = "which-key.nvim",
    config = function()
      require("plugins.which-key")
    end
  },

  -- Fidget
  {
    url = "https://github.com/j-hui/fidget.nvim",
    name = "fidget.vim",
    config = function()
      require("plugins.fidget")
    end
  },
}

function M.install()
  local any_installed = false
  local install_errors = {}

  for _, plugin in ipairs(plugins) do
    local success = install_plugin(plugin.url, plugin.name, plugin.branch)
    if success then
      any_installed = true
    end
  end

  if any_installed then
    print("Plugins installed! Please restart Neovim to load them.")
    return true
  end

  M.setup()
  return false
end

function M.update()
  for _, plugin in ipairs(plugins) do
    update_plugin(plugin.name)
  end
  print("All plugins updated! Please restart Neovim.")
end

function M.setup()
  for _, plugin in ipairs(plugins) do
    if plugin.config then
      local ok, err = pcall(plugin.config)
      if not ok then
        print("Error loading " .. plugin.name .. ": " .. tostring(err))
      end
    end
  end
end

local function all_plugins_installed()
  for _, plugin in ipairs(plugins) do
    local install_path = vim.fn.stdpath("data") .. "/site/pack/plugins/start/" .. plugin.name
    if not vim.loop.fs_stat(install_path) then
      return false
    end
  end
  return true
end

vim.api.nvim_create_user_command("PackInstall", M.install, { desc = "Install plugins" })
vim.api.nvim_create_user_command("PackUpdate", M.update, { desc = "Update plugins" })
vim.api.nvim_create_user_command("PackSetup", M.setup, { desc = "Setup plugin configurations" })

-- Auto-install and setup plugins
vim.defer_fn(function()
  if all_plugins_installed() then
    M.setup()
  else
    M.install()
  end
end, 0)

return M
