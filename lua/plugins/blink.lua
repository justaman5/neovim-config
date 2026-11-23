return {
	'saghen/blink.cmp',
	dependencies = {
		'saghen/blink.lib',
		'rafamadriz/friendly-snippets',
	},
	version = '1.*',

	build = function()
		--- build the fuzzy matcher, optionally add a timeout to `pwait(timeout_ms)`
		-- you can use `gb` in `:Lazy` to rebuild the plugin as needed
		require('blink.cmp').build():pwait()
	end,

	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
		keymap = { preset = 'default' },
		completion = { documentation = { auto_show = false } },
		sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },
		fuzzy = { implementation = "rust" },

		cmdline = {
			keymap = { preset = 'inherit' },
			completion = { menu = { auto_show = true } },
		},
	},
}


  

