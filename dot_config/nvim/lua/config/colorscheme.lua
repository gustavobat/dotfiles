-- Colorscheme Configuration
local default_theme = "terafox"

local setup_nightfox = function()
  local ok, nightfox = pcall(require, "nightfox")
  if not ok then
    return false
  end

  nightfox.setup({
    options = {
      styles = {
        comments = "italic",
      },
    },
  })

  return true
end

local setup_tokyonight = function()
  local ok, tokyonight = pcall(require, "tokyonight")
  if not ok then
    return false
  end

  tokyonight.setup({
    style = "storm",
    styles = {
      comments = { italic = true },
    },
  })
  return true
end

local function load_theme(theme_name)
  if theme_name == "terafox" then
    if setup_nightfox() then
      vim.cmd.colorscheme("terafox")
      return true
    end
  elseif theme_name == "tokyonight" then
    if setup_tokyonight() then
      vim.cmd.colorscheme("tokyonight")
      return true
    end
  end
  return false
end

if not load_theme(default_theme) then
  print("Failed to load " .. default_theme .. ", trying fallbacks...")

  if default_theme ~= "tokyonight" and load_theme("tokyonight") then
    print("Loaded tokyonight as fallback")
  elseif default_theme ~= "terafox" and load_theme("terafox") then
    print("Loaded terafox as fallback")
  else
    print("Loading default colorscheme")
    vim.cmd.colorscheme("default")
  end
end

vim.api.nvim_create_user_command("ColorScheme", function(opts)
  local theme = opts.args
  if load_theme(theme) then
    print("Loaded colorscheme: " .. theme)
  else
    print("Failed to load colorscheme: " .. theme)
  end
end, {
  desc = "Switch colorscheme",
  nargs = "?",
  complete = function()
    return { "terafox", "tokyonight" }
  end
})
