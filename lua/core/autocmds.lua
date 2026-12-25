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

-- =========| VARIABLES |============================================================

local autocmd_augroup = vim.api.nvim_create_augroup("jman_config", { clear = false, })

-- =========| HELPER FUNCTIONS |============================================================

local function unsaved_buffers()
	local unsaved = {}

	for _, buf in next, vim.api.nvim_list_bufs() do
		if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].buflisted and vim.bo[buf].modified then
			local name = vim.api.nvim_buf_get_name(buf)
			unsaved[#unsaved+1] = (name ~= "" and vim.fs.basename(name) or "[No Name]")
		end
	end

	return unsaved
end

-- =========| AUTOCMDS |============================================================

-- ==============================| safe manual quit
-- NOTE: note that this only works for manual commands that the user inputs, plugins that do vim.cmd("<cmd>qa<cr>") are not binded and should not
-- so the plugin handles safety itself before quitting
vim.api.nvim_create_autocmd("CmdlineLeave", {
	group = autocmd_augroup,
	callback = function()
		if vim.v.event.cmdtype ~= ":" or vim.v.event.abort then return end

		local raw_cmd = vim.fn.getcmdline()
		local ok, parsed = pcall(vim.api.nvim_parse_cmd, raw_cmd, {})
		if not ok or not parsed.cmd then return end

		-- NOTE: Remove wq/wqall/xit/xall if you want save-and-quit commands to proceed normally
		if EXIT_CMDS[parsed.cmd] and not parsed.bang then
			local unsaved = unsaved_buffers()

			if #unsaved > 0 then
				vim.fn.setcmdline("")

				local txt = ""
				for i = 1, #unsaved do txt = "\n   " .. unsaved[i] end

				vim.schedule(function()
					vim.notify(
						"Action cancelled (:" .. parsed.cmd .. "), some buffers have unsaved changes:" .. txt,
						vim.log.levels.WARN
					)
				end)
			end
		end
	end,
})
