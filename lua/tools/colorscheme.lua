local M = {}

-- helper to read a color (fg or bg) from an active highlight group and return it as a hex string
M.hl_hex = function(group, attribute, follow_links)
	local should_not_follow = follow_links == false
	local h = vim.api.nvim_get_hl(0, { name = group , link = should_not_follow})
	return h[attribute] and string.format("#%06x", h[attribute]) or nil
end

return M
