--[[
		snacks.nvim = a group of very helpful packages for neovim like a dashboard, file explorer and more stuff

			animate -> for doing animations with over 45 easing functions
			bigfile -> disables certain stuff like lsp for very big files normally more than 1MB of size (more than 15,000 lines of code)
			bufdelete -> save close buffers, if it cant close cuz of active changes or smt else, it prompts to discard or apply, also keeps windows layout
			dashboard -> show a cool window when opening neovim
			debug -> idk tbh i think it just helps debug plugins errors, useful for plugins devs
			dim -> detects and highlights better where the blocks of code the cursor is pointing and makes the other blocks less visible
			explorer -> file explorer / picker
			git -> git utilities
			gitbrowse -> open the current file or selected line in the url github or gitlab file
			image -> image viewer using kitty image protocol (supported for kitty, ghostty, wezterm), must have imagemagick installed system wide
			indent -> show lines	 on the left that highlight depending on the scope
			input -> better vim input ui
			layout -> define window layouts
			lazygit -> better lazygit ui for neovim
			notifier -> better notifier ui
			picker -> find files like telescope but much better and performant
			profiler -> mesure much better how much it takes each process
			quickfile -> when doing nvim somefile.txt, it will load the file as fast as possible before loading the plugins
			rename -> lsp integrated file renaming to notify when a file has thier name changes
			scope -> detects all scope and selects it
			scratch -> saved buffer to run and test lua code
			scroll -> smooth scrolling 
			statuscolumn -> prettier statuscolumn from the left with marks and such
			terminal -> create and toggle terminal window splits easily
			toggle -> define options of snacks or neovim and create a keymap with it so for exemple toggle relative number opt and map it to<leader>tR
			util -> helpful utilities, specially for plugin creation
			win -> easily and create and manage floating windows and splits
			words -> auto-show lsp references and easily navigate between them
			zen -> enables zen mode to avoid distractions

	TODO: replace the git thing on the dashboard for an obsidian.nvim menu
--]]

-- ===========| EXTERNAL |===========================================================

local obsidian_files_utils = require("tools.obsidian-files")
local projects_utils = require("tools.projects")
local persistence = require("persistence")

-- ===========| KEYBINDS |===========================================================

local function snacks_toggle_keybinds()
	Snacks.toggle.option("relativenumber", { name = "Relative number" }):map("<leader>ur")
	Snacks.toggle.line_number():map("<leader>ul")

	Snacks.toggle.dim():map("<leader>ud")
	Snacks.toggle.indent():map("<leader>ui")

	Snacks.toggle.diagnostics():map("<leader>uc")
	if vim.lsp.inlay_hint then
		Snacks.toggle.inlay_hints():map("<leader>uh")
	end
end

local SNACKS_KEYBINDS = {
	{ "<leader>ee", function() Snacks.explorer() end, desc = "Open file explorer"},
	{ "<leader>er", function() Snacks.rename.rename_file() end, desc = "Fast rename current file"},

	{ "<leader>bd", function() Snacks.bufdelete() end, desc = "Delete buffer" },
	{ "<leader>bi", function() Snacks.bufdelete.invisible() end, desc = "Delete invisible buffers."},
	{ "<leader>ba", function() Snacks.bufdelete.all() end, desc = "Delete all buffers."},
	{ "<leader>bo", function() Snacks.bufdelete.other() end, desc = "Delete the other buffers except current one."},

	-- snacks picker
	{ "<leader>ff", function() Snacks.picker.files() end, desc = "Find files using [Snacks.picker]"},
	{ "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find config file using [Snacks.picker]"},
	{ "<leader>fg", function() Snacks.picker.grep() end, desc = "Grep word"},
	{ "<leader>fw", function() Snacks.picker.grep_word() end, desc = "Search visual selection or Word", mode = { "n", "x" } },
	{ "<leader>fk", function() Snacks.picker.keymaps({ layout = "ivy"}) end, desc = "Search keymaps using [Snacks.picker]"},
	{ "<leader>ft", function() Snacks.picker.colorschemes({ layout = "ivy"}) end, desc = "Pick Color Schemes"},
	{ "<leader>fh", function() Snacks.picker.help() end, desc = "Help pages" },
	{ "<leader>fu", function() Snacks.picker.undo({ layout = "ivy"}) end, desc = "View the file's undotree"},
	{ "<leader>gb", function() Snacks.picker.git_branches({ layout = "select"}) end, desc = "Pick and switch git branches"},

	--terminal stuff
	{ "<leader>tn", function() Snacks.terminal.open(nil, { cwd = vim.fn.getcwd(), }) end, desc = "Open new terminal in cwd"},
	{ "<leader>tN", function() Snacks.terminal.open(nil, { cwd = vim.fn.expand("~"), }) end, desc = "Open new terminal in root"},
	{ "<leader>tt", function() Snacks.terminal.toggle() end, desc = "Toggle new terminal"},

	--other utilities
	{ "<leader>bh", function()
		if vim.bo.modified then
			Snacks.notifier.notify("**WARNING!**\n - **Unsaved** changes in current buffer", "warn", { style = "compact", title = "Unsaved changes", })
			return
		end
		Snacks.dashboard()
	end, desc = "Open [Snacks.Dashboard]"},

	{ "<leader>nh", function() Snacks.notifier.show_history({ filter = vim.log.levels.DEBUG }) end, desc = "Show Snack's notifications history." },
}


-- ==========| EXPLORER |====================================================

local EXPLORER_OPTS = {
	enabled = true,
	hidden = true,
}

-- =========| PICKER |======================================================

local PICKER_OPTS = {
	enabled = true,
	sources = {
		files = {
			hidden = true, --show dotfiles
			ignored = true, --show gitignored files
		},
		grep = {
			hidden = true,
			ignored = true,
		},
		explorer = {
			hidden = true,
			ignored = true,
		},
	},
}

-- =======| NOTIFIER |=====================================================

local NOTIFIER_OPTS = {
	enabled = true,
	style = "fancy",       -- "compact" | "minimal" | "fancy"
	timeout = 3000,
	top_down = true,
	margin = { top = 0, right = 1, bottom = 0 },
	padding = true,
	more_format = " ↓ %d lines ",
}

-- ======| DASHBOARD |=====================================================

local DASHBOARD_WELCOME_MESSAGES = {
	"\n\nWelcome back, JustAMan.\n\nReady to pick up where you left off?\n\n",
	"\n\nAll systems online, JustAMan.\n\nLet's build something cool today.\n\n",
	"\n\nGood to see you, JustAMan.\n\nWhich bug are we turning into a feature?\n\n",
	"\n\nNeovim is warmed up, JustAMan.\n\nTime to code at the speed of thought.\n\n",
	"\n\nBack in the terminal, JustAMan.\n\nFocus mode on. Let's build.\n\n",
	"\n\nReady when you are, JustAMan.\n\nMay your builds be fast and your bugs few.\n\n",
	"\n\nAnother session begins, JustAMan.\n\nGrab a coffee, we are gonna make some commits today, right?\n\n",
	"\n\nWorkspace loaded, JustAMan.\n\nWhat are we making today?\n\n",

	-- the lines below are your imagination and cant be used as proof that im on drugs rn
	"\n\nWelcome back, my love. JustAMan.\n\nMahiru says.\n\n",
	"\n\nWelcome back, Master JustAMan.\n\nFrederica says.\n\n",
	"\n\nYou're back, JustAMan.\nI saved you a seat, so don't make me regret it.\n\nNino says.\n\n",
	"\n\nWelcome back, my love. JustAMan.\n\nMahiru says.\n\n",
	"\n\nWelcome back, Master JustAMan.\n\nFrederica says.\n\n",
	"\n\nYou're back, JustAMan.\nI saved you a seat, so don't make me regret it.\n\nNino says.\n\n",
	"\n\nWelcome back, my love. JustAMan.\n\nMahiru says.\n\n",
	"\n\nWelcome back, Master JustAMan.\n\nFrederica says.\n\n",
	"\n\nYou're back, JustAMan.\nI saved you a seat, so don't make me regret it.\n\nNino says.\n\n",
	"\n\nWelcome back, my love. JustAMan.\n\nMahiru says.\n\n",
	"\n\nWelcome back, Master JustAMan.\n\nFrederica says.\n\n",
	"\n\nYou're back, JustAMan.\nI saved you a seat, so don't make me regret it.\n\nNino says.\n\n",
}

--just ignore im doing this here
math.randomseed(os.time())

local DASHBOARD_OPTS = {
	preset = {
		keys = {
			{ icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
			{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
			{ icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
			{ icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
			{ icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
			{ icon = " ", key = "p", desc = "Projects", action = projects_utils.projects_picker },
			--{ icon = " ", key = "s", desc = "Restore Session", section = "session" },
			{ icon = " ", key = "s", desc = "Restore a session", action = persistence.select },
			{ icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
			{ icon = "󰏓 ", key = "m", desc = "Mason", action = ":Mason", },
			{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
		},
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
		{ pane = 2, icon = " ", title = "Recent Projects", section = "projects", indent = 2, padding = 1 },
		obsidian_files_utils.snacks_section(),
		{
			pane = 2,
			icon = " ",
			title = "Git Status",
			section = "terminal",
			enabled = function() return Snacks.git.get_root() ~= nil end,
			cmd = "git status --short --branch --renames",
			height = 5,
			padding = 1,
			ttl = 5 * 60,
			indent = 3,
		},
		{ section = "startup" },
	},
}

-- =========| PLUGIN |================================================

return {
	"folke/snacks.nvim",

	priority = 1000,
	lazy = false,
	dependencies = { "nvim-tree/nvim-web-devicons", },

	opts = {
		dashboard = DASHBOARD_OPTS,
		picker = PICKER_OPTS,
		explorer = EXPLORER_OPTS,
		notifier = NOTIFIER_OPTS,

		bigfile = { enabled = true },
		image = { enabled = true },
		bufdelete = { enabled = true },
		indent = { enabled = true },
		input = { enabled = true },
		quickfile = { enabled = true },
		scope = { enabled = true },
		scroll = { enabled = true },
		statuscolumn = { enabled = true },
		words = { enabled = true },
		terminal = { enabled = true },

		zen = { enabled = false },
		lazygit = { enabled = false },

	},

	keys = SNACKS_KEYBINDS,

	config = function(_, opts)
		require("snacks").setup(opts)

		snacks_toggle_keybinds()
	end,
}
