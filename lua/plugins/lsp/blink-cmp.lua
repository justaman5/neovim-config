--[[
		blink.cmp = package that helps with autocomplete with support for langauge servers
--]]

return {
	"saghen/blink.cmp",
	dependencies = {
		"saghen/blink.lib",
		"rafamadriz/friendly-snippets",
	},
	version = '1.*',

	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
		keymap = { preset = "default" },
		completion = { documentation = { auto_show = false } },

		sources = {
			default = { "lsp", "path", "snippets", "buffer" },
			per_filetype = {
				lua = { inherit_defaults = true, "lazydev" },
			},
			providers = {
				lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 }, -- priorize more lazydev recomendations
			},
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
