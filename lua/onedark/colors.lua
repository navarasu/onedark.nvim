local colors = require("onedark.palette")

-- With background=light every style uses its light version: 'dark' -> 'light', 'deep' -> 'light_deep'
local function palette_name()
	local style = vim.g.onedark_config.style
	if style == "light" or vim.o.background ~= "light" then return style end
	return style == "dark" and "light" or "light_" .. style
end

local function select_colors()
	colors = vim.tbl_deep_extend("force", colors, vim.g.onedark_config.theme_colors)

	local selected = { none = "none" }
	selected = vim.tbl_extend("force", selected, colors[palette_name()])
	selected = vim.tbl_extend("force", selected, vim.g.onedark_config.colors)
	return selected
end

return select_colors()
