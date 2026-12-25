-- =========| CONFIGURATION |============================================================

local EXIT_CMDS = {
	quit = true,
	qall = true,
	--wq = true,
	--wqall = true,
	--xit = true,
	--xall = true,
	exit = true,
	restart = true,
}

-- =========| HELPER FUNCTIONS |============================================================

local function has_unsaved_buffers()
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		-- Only check loaded, normal/listed buffers that have unsaved modifications
		if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].buflisted and vim.bo[buf].modified then
			local name = vim.api.nvim_buf_get_name(buf)
			return true, (name ~= "" and vim.fn.fnamemodify(name, ":t") or "[No Name]")
		end
	end
	return false, nil
end

-- =========| AUTOCMDS |============================================================

-- ==============================| safe manual quit
-- TODO: note that this only works for manual commands that the user inputs, plugins that do vim.cmd("<cmd>qa<cr>") are not binded and should not
-- so the plugin handles safety itself before quitting
vim.api.nvim_create_autocmd("CmdlineLeave", {
	group = vim.api.nvim_create_augroup("PreventExitWithUnsavedBuffers", { clear = true }),
	callback = function()
		if vim.v.event.cmdtype ~= ":" or vim.v.event.abort then return end

		local raw_cmd = vim.fn.getcmdline()
		local ok, parsed = pcall(vim.api.nvim_parse_cmd, raw_cmd, {})
		if not ok or not parsed.cmd then return end

		-- Note: Remove wq/wqall/xit/xall if you want save-and-quit commands to proceed normally
		if EXIT_CMDS[parsed.cmd] and not parsed.bang then
			local blocked, buf_name = has_unsaved_buffers()
			if blocked then
				vim.fn.setcmdline("")
				vim.schedule(function()
					vim.notify(
						"Action cancelled (:" .. parsed.cmd .. "): '" .. buf_name .. "' has unsaved changes.",
						vim.log.levels.WARN
					)
				end)
			end
		end
	end,
})
