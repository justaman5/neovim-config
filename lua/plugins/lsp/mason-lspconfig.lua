--[[
		mason-lspconfig: works like a translator for packages for mason, installs the packages and updates them
--]]

-- =========| EXTERNAL |=====================================================

local icons = require("config.icons")

-- =========| VARIABLES |=========================================================

-- private "layer" for our extmarks, so clearing it never touches other plugins
local inactive_ns = vim.api.nvim_create_namespace("clangd_inactive")
local autocmd_augroup = vim.api.nvim_create_augroup("jman_config", { clear = false, })

-- =========| HELPER |==============================================================

-- clangd sends the list of disabled ranges (#if 0, undefined #ifdef...), we paint them
local function paint_inactive_regions(_, result)
	local buf = vim.uri_to_bufnr(result.textDocument.uri) -- transform the uri file path to the buffer open
	if not vim.api.nvim_buf_is_loaded(buf) then return end -- if the buffer is not loaded fuck you

	vim.api.nvim_buf_clear_namespace(buf, inactive_ns, 0, -1) -- remove old paint

	for _, r in next, result.regions do -- loop over every disabled block/region
		-- add a special mark (extmark) on that region, we can paint it so this is where we set the color
		vim.api.nvim_buf_set_extmark(buf, inactive_ns, r.start.line, 0, {
			end_row = r["end"].line,
			end_col = r["end"].character,
			hl_group = "ClangdInactiveRegions",	-- defined in the colorscheme file
			hl_eol = true,					-- paint past the end of the line too
			priority = 200,					-- above treesitter (100) and semantic tokens (125)
		})
	end
end

-- =========| CONFIGS |==========================================================

local LSP_ENSURE_INSTALLED = {
	"lua_ls",				-- lua
	--"rust_analyzer",		--rust
	--"gopls",				-- go, needs go installed in your system
	"clangd",				-- C and C++
	"neocmake",				-- cmake
	--"autotools_ls"		-- Make, very lightweight and its a python package so needs python installed
}
local SERVER_CONFIGS = {
	-- =============================================| lua-ls
	lua_ls = {
		settings = {
			Lua = {
				workspace = { checkThirdParty = false }, -- stops it scanning/asking about 3rd-party libs
				telemetry = { enable = false },
				completion = { callSnippet = "Replace" },
			},
		},
	},
	-- =============================================| clangd
	clangd = {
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
		},

		-- tell clangd we understand inactive regions, override blink.cmp capabilities just for clangd
		capabilities = {
			textDocument = { inactiveRegionsCapabilities = { inactiveRegions = true } },
		},

		handlers = {
			-- clangd sends the list of disabled ranges, we paint them
			["textDocument/inactiveRegions"] = paint_inactive_regions,
		},
	},

	-- ==========================================| all LSP
	["*"] = {
		capabilities = {
			workspace = {
				fileOperations = {
					didRename = true,
					willRename = true,
				},
			},
        },
	},
}

-- ==========| HELPER FUNCTIONS |===========================================================

local function setup_diagnostics()
	vim.diagnostic.config({
		-- inline text at the end of the line with the diagnostic message
		virtual_text = {
			prefix = "󰀨 ",
			source = "if_many",
			spacing = 2,
		},

		signs = {
			text = {
				[vim.diagnostic.severity.ERROR] = icons.code_error,
				[vim.diagnostic.severity.WARN] = icons.code_warn,
				[vim.diagnostic.severity.INFO] = icons.code_info,
				[vim.diagnostic.severity.HINT] = icons.code_hint,
			},
		},

		underline = true,
		update_in_insert = false,
		severity_sort = true,
	})
end

local function setup_servers()
	-- server specific settings, they get merged on top of the "*" ones
	for name, config in next, SERVER_CONFIGS do vim.lsp.config(name, config) end
end

-- callback that sets keybinds for lsp only when lsp is enabled for that file
local function on_lsp_attach(ev)
	local opts = { buffer = ev.buf, silent = true, }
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

	opts.desc = "Go to implementation"
	vim.keymap.set("n", "gI", vim.lsp.buf.implementation, opts)

	opts.desc = "Go to T[y]pe definition"
	vim.keymap.set("n", "gY", vim.lsp.buf.type_definition, opts)

	opts.desc = "Show documentation under cursor"
	vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)

	opts.desc = "Signature help"
	vim.keymap.set("n", "<c-k>", vim.lsp.buf.signature_help, opts)

	opts.desc = "Force to restart the active LSP"
	vim.keymap.set("n", "<leader>cR", "<cmd>lsp restart<CR>", opts)

	opts.desc = "Rename symbol LSP"
	vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, opts)

	opts.desc = "See available code actions"
	vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)

	opts.desc = "Show line diagnostics"
	vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, opts)
end

-- ======| PLUGINS |==================================================================

return {
	"mason-org/mason-lspconfig.nvim",

	dependencies = {
		"mason-org/mason.nvim", -- downloads the servers
		"neovim/nvim-lspconfig", -- default config for each server
	},

	config = function()
		setup_diagnostics()
		setup_servers() -- must run BEFORE mason-lspconfig enables the servers

		require("mason-lspconfig").setup({
			ensure_installed = LSP_ENSURE_INSTALLED,
			automatic_enable = true, -- calls vim.lsp.enable() for each installed server
		})

		vim.api.nvim_create_autocmd("LspAttach", { group = autocmd_augroup, callback = on_lsp_attach })
	end,
}
