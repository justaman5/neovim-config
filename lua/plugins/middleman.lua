return {
	dir = vim.fn.expand("~/dev-workspace/middleman.nvim"),  -- your local copy, no GitHub needed
	name = "middleman.nvim",

	cmd = {
		"MiddlemanBuild",
		"MiddlemanRun",
		"MiddlemanDiscover",
		"MiddlemanTestDiscover"
	},

	opts = { },     -- lazy calls setup(opts) for you
}
