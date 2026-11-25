------------------------------// DASHBOARD \\---------------------------------

local DASHBOARD_WELCOME_MESSAGES = {
	"\n\nWelcome back, JustAMan.\n\nReady to continue your projects?\n\n",
	"\n\nSystems online, JustAMan.\n\nLet's make something cool today.\n\n",
	"\n\nGood to see you, JustAMan.\n\nWhich bug are we turning into a feature?\n\n",
	"\n\nNeovim is warmed up, JustAMan.\n\nTime to write code at the speed of thought.\n\n",
	"\n\nBack in the terminal, JustAMan.\n\nFocus mode on, let's build.\n\n",
	"\n\nReady when you are, JustAMan.\n\nLets hope your builds are fast without bugs!\n\n",
	"\n\nAnother session begins, JustAMan.\n\nGrab a coffee, we are gonna make some commits today, right?\n\n",
	"\n\nWorkspace loaded, JustAMan.\n\nWhat are we making today?\n\n",
}

math.randomseed(os.time())

local DASHBOARD_OPTS = {
	keys = {
      { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
      { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
      { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
      { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
      { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
      { icon = " ", key = "s", desc = "Restore Session", section = "session" },
      { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
      { icon = " ", key = "q", desc = "Quit", action = ":qa" },
   },
	sections = {
		{ section = "header" },
		{
      	pane = 2,
			title = DASHBOARD_WELCOME_MESSAGES[math.random(1, #DASHBOARD_WELCOME_MESSAGES)],
      	height = 5,
      	padding = 1,
    	},
		{ section = "keys", gap = 1, padding = 1 },
		{ pane = 2, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
		{ pane = 2, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
		{
			pane = 2,
			icon = " ",
			title = "Git Status",
			section = "terminal",
			enabled = function()
				return Snacks.git.get_root() ~= nil
			end,
			cmd = "git status --short --branch --renames",
			height = 5,
			padding = 1,
			ttl = 5 * 60,
			indent = 3,
		},
		{ section = "startup" },
	},	
}

----------------------------// MAIN \\------------------------------
return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
  
	dependencies = {
		{
			"nvim-tree/nvim-web-devicons",
			opts = {
				default = true,
			},
		},
	},
  
	opts = {
		bigfile = { enabled = true },
		image = { enabled = true, },
		dashboard = DASHBOARD_OPTS,
		explorer = { enabled = false },
		indent = { enabled = true },
		input = { enabled = true }, 
		picker = { enabled = true },
		notifier = { enabled = true }, 
		quickfile = { enabled = true },
		scope = { enabled = true }, 
		scroll = { enabled = true },
		statuscolumn = { enabled = true },
		words = { enabled = true },
		terminal = { enabled = true },
		--lazygit = { enabled = true },
	},
	
	init = function()
		vim.api.nvim_create_user_command("Dashboard", function()
			if vim.bo.modified then
				Snacks.notifier("WARNING!\n\nUnsaved changes in current buffer", { level = "warn" })
			end
			Snacks.dashboard()
		end, { desc = "Open snacks dashboard" })
	end,
}
