-- Autopairs
local ok, autopairs = pcall(require, "nvim-autopairs")
if not ok then
  return
end

autopairs.setup({})

-- Integration with nvim-cmp
local ok_cmp, cmp = pcall(require, "cmp")
if ok_cmp then
  local cmp_autopairs = require("nvim-autopairs.completion.cmp")
  cmp.event:on(
    "confirm_done",
    cmp_autopairs.on_confirm_done()
  )
end
