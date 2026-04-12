local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

local general = augroup("General", { clear = true })

autocmd("TextYankPost", {
  group = general,
  pattern = "*",
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
  end,
  desc = "Highlight yanked text",
})

autocmd("BufWritePre", {
  group = general,
  pattern = "*",
  command = "%s/\\s\\+$//e",
  desc = "Remove trailing whitespace on save",
})

autocmd("VimResized", {
  group = general,
  pattern = "*",
  command = "tabdo wincmd =",
  desc = "Auto-resize splits when Vim is resized",
})

local lsp_group = augroup("LspGroup", { clear = true })
autocmd("LspAttach", {
  group = lsp_group,
  callback = function(event)
    local bufnr = event.buf
    local client = vim.lsp.get_client_by_id(event.data.client_id)

    -- Set up LSP keymaps (defined in keymaps.lua)
    _G.lsp_keymaps(bufnr)

    -- Enable inlay hints if supported
    if client and client.server_capabilities.inlayHintProvider and vim.lsp.inlay_hint then
      vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
    end
  end,
  desc = "LSP actions when server attaches",
})

-- File type specific settings
local filetype_group = augroup("FileTypeSettings", { clear = true })

autocmd("FileType", {
  group = filetype_group,
  pattern = { "html", "lua" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
  end,
  desc = "Set 2-space indentation for specific filetypes",
})

autocmd("BufWritePre", {
  group = general,
  callback = function(event)
    if event.match:match("^%w%w+://") then
      return
    end
    local file = vim.loop.fs_realpath(event.match) or event.match
    vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
  end,
  desc = "Create directory if it doesn't exist when saving",
})

vim.api.nvim_create_autocmd({ "VimEnter" }, {
  callback = function(data)
    vim.defer_fn(function()
	  local ok, nvim_tree = pcall(require, "nvim-tree.api")
	  if not ok then
	  	return
	  end
      local is_directory = vim.fn.isdirectory(data.file) == 1

      if not is_directory then
        local is_real_file = vim.fn.filereadable(data.file) == 1
        local is_unnamed = data.file == "" and vim.bo[data.buf].buftype == ""
        if not is_real_file and not is_unnamed then
          return
        end
        nvim_tree.tree.toggle({ focus = false, find_file = true, })
        return
      end

      vim.cmd.cd(data.file)
      nvim_tree.tree.open()
    end, 10)
  end,
  desc = "Auto-open nvim-tree on startup, either showing file or opening directory",
})
