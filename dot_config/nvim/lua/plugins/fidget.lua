-- Fidget
local ok, fidget = pcall(require, "fidget")
if not ok then
	return
end

fidget.setup({
	text = {
		spinner = 'dots'
	},
	fmt = {
		stack_upwards = true
	}
})
