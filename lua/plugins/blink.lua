--[[
		blink.cmp = package that helps with autocomplete with support for langauge servers
--]]

return {
	'saghen/blink.cmp',
	dependencies = {
		'saghen/blink.lib',
		'rafamadriz/friendly-snippets',
	},
	version = '1.*',

	build = function()
		---@build the fuzzy matcher, optionally add a timeout to `pwait(timeout_ms)`
		-- you can use `gb` in `:Lazy` to rebuild the plugin as needed
		require('blink.cmp').build():pwait()
	end,

	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
		keymap = { preset = 'default' },
		completion = { documentation = { auto_show = false } },
		sources = {
			default = {
				"lazydev", "lsp", "path", "snippets", "buffer"
			},
			providers = {
				lazydev = {
					name = "LazyDev",
					module = "lazydev.integrations.blink",
					-- make lazydev completions top priority (see `:h blink.cmp`)
					score_offset = 100,
				},
			},
		},

		fuzzy = { implementation = "rust" },

		cmdline = {
			keymap = { preset = 'inherit' },
			completion = { menu = { auto_show = true } },
		},
	},

	config = function(_, opts)
		require("blink.cmp").setup(opts)

		vim.lsp.config("*", {
			capabilities = require("blink.cmp").get_lsp_capabilities(),
		})
	end,
}
