--[[
		mason-lspconfig: works like a translator for packages for mason, installs the packages and updates them
--]]
--

--------------------------------------------// CONFIGS \\---------------------------------------
local LSP_ENSURE_INSTALLED = {
	"lua_ls", -- lua
	--"rust_analyzer", rust
	--"gopls",  -- go, needs go installed in your system
	"clangd",  -- C and C++
	--"neocmake", -- cmake
	--"autotools_ls" -- Make, very lightweight and its a python package so needs python installed
}

local LSP_CONFIG_HANDLERS = {
	------------------------------ lua_ls
	["lua_ls"] = function()
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					workspace = { checkThirdParty = false }, -- stops it scanning/asking about 3rd-party libs
					telemetry = { enable = false },
					completion = { callSnippet = "Replace" },
				},
			},
		})
	end,

	["clangd"] = function()
		vim.lsp.config("clangd", {
			cmd = {
				"clangd",
				"--background-index",
				"--clang-tidy",
			},
			root_markers = {
				'compile_commands.json',
				'compile_flags.txt',
				'configure.ac',
				'Makefile',
				'meson.build',
				'.git'
			}
		})
	end,
}

-------------------------------------------// HELPER FUNCTIONS \\----------------------------------------

-- callback that sets keybinds for lsp only when lsp is enabled for that file
local function lsp_attach_keybinds(ev)
	local opts = { buffer = ev.buf }
	local client = vim.lsp.get_client_by_id(ev.data.client_id)

	-- disable semantic tokens (highlighting styling like a treesitter), they cause lag and treesitters r better in general	
	if client and client.server_capabilities.semanticTokensProvider then
		client.server_capabilities.semanticTokensProvider = nil
	end

	-- enables inlay hints if supported
	if client and client.server_capabilities.inlayHintProvider then
		vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
	end

	opts.desc = "Go to declaration"
	vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)

	opts.desc = "Go to definition"
	vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)

	opts.desc = "Show documentation under cursor"
	vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)

	opts.desc = "Force to restart the active LSP"
	vim.keymap.set("n", "<leader>lsr", "<cmd>lsp restart<CR>", opts)

	opts.desc = "Rename symbol LSP"
	vim.keymap.set("n", "<leader>rs", vim.lsp.buf.rename, opts)

	opts.desc = "See available code actions"
	vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)

	opts.desc = "Show line diagnostics"
	vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
end

-----------------------------------------// PLUGINS \\------------------------------------------

return {
	"mason-org/mason-lspconfig.nvim",

	dependencies = {
		"mason-org/mason.nvim", -- downloads the servers
		"neovim/nvim-lspconfig", -- default config for each server
	},

	config = function()
		-- show inline virtual text displaying the diagnostic on that line
		vim.diagnostic.config({
			virtual_text = {
				prefix = "󰀨 ",
				spacing = 2,
			},

			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = " ",
					[vim.diagnostic.severity.WARN] = " ",
					[vim.diagnostic.severity.INFO] = " ",
					[vim.diagnostic.severity.HINT] = " ",
				},
			},

			--signs = true,
			underline = true,
			update_in_insert = false,
			severity_sort = true,
		})

		-- call a config func for each lsp before initializing them
		for _, name in next, LSP_ENSURE_INSTALLED do LSP_CONFIG_HANDLERS[name]() end

		require("mason-lspconfig").setup({
			ensure_installed = LSP_ENSURE_INSTALLED,
			automatic_enable = true, -- calls vim.lsp.enable() for each installed server
		})

		-- Keymaps only active in buffers with an LSP attached
		vim.api.nvim_create_autocmd("LspAttach", {
			callback = lsp_attach_keybinds
		})
	end,

}
