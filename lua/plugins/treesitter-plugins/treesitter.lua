--[[
		nvim-treesitter: basically a manager plugin for the tree-sitter-cli that turns the code into an abstract syntax tree (AST) to make other plugins easier to understand
								well it kinda adds the coloring text thing depending on language, its faster than the default regax engine from neovim but uses 
								way more memory since it keeps an syntax tree in memory
	 
		NOTE: that u need to have the tree-sitter-cli must be installed system-wide via the package manager of the system
		PERF: since the CLI its written in C, its very fast 
		WARN: to uninstall the parsers before deleting the plugin run :TSUninstall all, they live inside the ~/.local/share/nvim/site/[paser/queries]

		TODO: add packages like and also load them from here but from treesitter_plugins
			* nvim-treesitter-textobjects -- moving lines swapping, and such
			* srr.nvim -- match pattern searching on files (ctrl + F),
			* flash.nvim -- for fast movements
			* nvim-treesitter-textsubjects -- for selecting stuff

		NOTE: srr.nvim only supports some languages listed in the official repo
--]]


-- =============| CONFIGURATIONS |=============================================================

local MAX_FILESIZE_FOR_TREESITTER = 250 * 1024 -- 250 KB around 7500+ lines of code (lines * bytes per line / 1024)
local TREESITTER_PARSERS = {
	'c',
	"cpp",
	"go",
	"rust",
	"cmake",
	"lua",

	"json",
	"vim",
	"vimdoc",

	"query",
	"diff",
	"printf",

	"bash",
	"zsh",

	"markdown",
	"markdown_inline",

	"yaml",
	"toml",

	"glsl",
}

-- ===========| VARIABLES |================================================================

local autocmd_augroup = vim.api.nvim_create_augroup("jman_config", { clear = false, })

-- ===========| HELPER FUNCTIONS |=========================================================

local function validate_activation(args)
	local success, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(args.buf))
	if success and stats and stats.size > MAX_FILESIZE_FOR_TREESITTER then return end

	pcall(vim.treesitter.start, args.buf) -- pcall, ignores filetpes with no parser
end

-- ===========| PLUGIN |==================================================================

return {
	"nvim-treesitter/nvim-treesitter", -- the tree-sitter CLI must be installed via the system package manager or mason

	branch = "main",
	lazy = false, -- load at startup, main branch doesnt support lazy loading so yea 
	build = ":TSUpdate", -- update installed parsers whenever updating the plugin with lazy.nvim

	config = function()
		-- install missing parsers from your list, needs tree-sitter-cli and gcc
		require("nvim-treesitter").install(TREESITTER_PARSERS)

		-- enable treesitter highlighting automatically, skipping files > 250 KB
		-- also disables the old regax engine from neovim, but fallbacks to it for big files or non installed file types
		vim.api.nvim_create_autocmd("FileType", {
			group = autocmd_augroup,
			callback = validate_activation,
		})
	end,
}
