--[[
		blink.cmp = package that helps with autocomplete with support for langauge servers
--]]

-- =============| CONFIGURATIONS |=========================================================

-- lsp for lsp completion, path for path directory completion, snippets for short trigger that trigger actions, buffer for words on the active buffer
local DEFAULTS_PROVIDERS = { "lsp", "path", "snippets", "buffer"}

local PROVIDERS_PER_FILETYPE = {
	lua = { inherit_defaults = true, "lazydev" },	-- adds default + only enable for lua files
	markdown = { "lsp", "path", "snippets" },			-- no buffer words in markdown files
}

local PROVIDERS_CONFIGS = {
	lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 }, -- priorize more lazydev recomendations
	lsp = { score_offset = 50 },
	snippets = { score_offset = 25 },
	path = { score_offset = 15 },
	buffer = { score_offset = -10 },
}

-- ==========| PLUGIN |==================================================================

return {
	"saghen/blink.cmp",
	dependencies = {
		"saghen/blink.lib",
		--"rafamadriz/friendly-snippets", -- predefined snippets for many languages
	},
	version = '1.*',

	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
		keymap = { preset = "default" },
		completion = { documentation = { auto_show = true, auto_show_delay_ms = 100, } },

		sources = {
			default = DEFAULTS_PROVIDERS,
			per_filetype = PROVIDERS_PER_FILETYPE,
			providers = PROVIDERS_CONFIGS,
		},

		fuzzy = { implementation = "rust" }, -- fuzzy matcher rust implementation

		cmdline = {
			keymap = { preset = 'inherit' },
			completion = { menu = { auto_show = true } },
		},
	},

	config = function(_, opts)
		require("blink-cmp").setup(opts)

		-- tells the vim lsp api what are the capabilities of blink.cmp
		vim.lsp.config("*", {
			capabilities = require("blink.cmp").get_lsp_capabilities(),
		})
	end,
}
