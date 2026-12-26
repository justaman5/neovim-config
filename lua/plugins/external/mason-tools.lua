--[[
		mason-tools-installer.nvim: works as an extension for ensuring that certain packages are installed and detect package updates
		even when not inside mason's dashboard
--]]


return {
	"WhoIsSethDaniel/mason-tool-installer.nvim",

	dependencies = {
		"mason-org/mason.nvim"
	},

	opts = {
		-- language servers are here instead of mason-lspconfig cuz lspconfig doesnt provide auto update and mason-tools does
		ensure_installed = {
			"tree-sitter-cli", -- tree-sitter-cli, currently ubuntu version is a bit older compared to the one that nvim-treesitter needs

			"lua_ls",			-- lua
			--"rust_analyzer",		--rust
			--"gopls",				-- go, needs go installed in your system
			"clangd",			-- C and C++
			"neocmake",			-- cmake
			--"autotools_ls"		-- Make, very lightweight and its a python package so needs python installed
		},

		run_on_start = true,
		start_delay = 3000, -- 3 second delay
		debounce_hours = 4, -- at least 4 hours between attempts to install/update
	}
}
