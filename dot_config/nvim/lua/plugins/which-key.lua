-- Which-key
local ok, which_key = pcall(require, "which-key")
if not ok then
  return
end

which_key.setup({
  preset = "modern",
  delay = 300,
  filter = function(mapping)
    if not mapping.desc or mapping.desc == "" then
      return false
    end

    local hidden = { "<silent>", "<cmd>", "<Cmd>", "<CR>", "call", "lua", "^:", "^ " }
    for _, hide_pattern in ipairs(hidden) do
      if mapping.desc:match(hide_pattern) then
        return false
      end
    end

    return true
  end,

  triggers = {
    { "<leader>", mode = { "n", "v" } },
    { "g", mode = { "n", "v" } },
    { "z", mode = { "n", "v" } },
    { "]", mode = { "n", "v" } },
    { "[", mode = { "n", "v" } },
  },

  replace = {
    ["<space>"] = "SPC",
    ["<cr>"] = "RET",
    ["<tab>"] = "TAB",
  },

  win = {
    border = "rounded",
    zindex = 1000,
  },
})

which_key.add({
  { "<leader>f", group = "File/Find" },
  { "<leader>ff", desc = "Find File" },
  { "<leader>fg", desc = "Live Grep" },
  { "<leader>fb", desc = "Find Buffers" },
  { "<leader>fh", desc = "Find Help" },
  { "<leader>fr", desc = "Recent Files" },
  { "<leader>fc", desc = "Colorschemes" },
  { "<leader>fm", desc = "Find Marks" },
  { "<leader>fk", desc = "Find Keymaps" },
  { "<leader>fs", desc = "Fuzzy Find in Buffer" },

  { "<leader>g", group = "Git" },
  { "<leader>gc", desc = "Git Commits" },
  { "<leader>gb", desc = "Git Branches" },
  { "<leader>gs", desc = "Git Status" },

  { "<leader>l", group = "LSP" },
  { "<leader>ld", desc = "Definitions/Diagnostics" },
  { "<leader>lt", desc = "Type Definitions" },
  { "<leader>ls", desc = "Document Symbols" },
  { "<leader>lw", desc = "Workspace Symbols" },
  { "<leader>le", desc = "Diagnostics" },

  { "<leader>h", group = "Git Hunks" },
  { "<leader>hs", desc = "Stage Hunk" },
  { "<leader>hr", desc = "Reset Hunk" },
  { "<leader>hS", desc = "Stage Buffer" },
  { "<leader>hu", desc = "Undo Stage Hunk" },
  { "<leader>hR", desc = "Reset Buffer" },
  { "<leader>hp", desc = "Preview Hunk" },
  { "<leader>hb", desc = "Blame Line" },
  { "<leader>hd", desc = "Diff This" },
  { "<leader>hD", desc = "Diff This ~" },

  { "<leader>t", group = "Toggle" },
  { "<leader>tb", desc = "Toggle Blame Line" },
  { "<leader>td", desc = "Toggle Deleted" },

  { "<leader>e", group = "Explorer" },
  { "<leader>ec", desc = "Collapse Explorer" },
  { "<leader>er", desc = "Refresh Explorer" },
  { "<leader>ep", desc = "Change Root to Parent" },
  { "<leader>ed", desc = "Change Root to Directory" },

  { "<leader>o", desc = "Open Explorer and Find File" },

  { "<leader>s", group = "Split" },
  { "<leader>sv", desc = "Split Vertical" },
  { "<leader>sh", desc = "Split Horizontal" },
  { "<leader>se", desc = "Equal Size" },
  { "<leader>sx", desc = "Close Split" },

  { "<leader>w", desc = "Save File" },
  { "<leader>q", desc = "Quit" },
  { "<leader>Q", desc = "Force Quit All" },
  { "<leader>bd", desc = "Delete Buffer" },
  { "<leader>ca", desc = "Code Action" },
  { "<leader>rn", desc = "Rename" },
  { "<leader>f", desc = "Format" },
  { "<leader>d", desc = "Diagnostic Float" },
  { "<leader>dl", desc = "Diagnostic Loclist" },
})
