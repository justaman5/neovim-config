--[[
		mason-lspconfig: works like a translator for packages for mason, installs the packages and updates them
--]]

local LSP_ENSURE_INSTALLED = {
	"lua_ls", -- lua
	--"gopls",  -- go, needs go installed in your system
	"clangd",  -- C and C++
	"neocmake", -- cmake
	--"autotools_ls" -- Make, very lightweight and its a python package so needs python installed
}


return {
	enabled = false,

	"mason-org/mason-lspconfig.nvim",

   dependencies = {
     "mason-org/mason.nvim",	-- downloads the servers
     "neovim/nvim-lspconfig", -- default config for each server
   },

   config = function()
      require("mason-lspconfig").setup({
			ensure_installed = LSP_ENSURE_INSTALLED,
			automatic_enable = true, -- calls vim.lsp.enable() for each installed server
      })

      -- Keymaps only active in buffers with an LSP attached
		vim.api.nvim_create_autocmd("LspAttach", {
			callback = function(ev)
				local o = { buffer = ev.buf }
				vim.keymap.set("n", "gd", vim.lsp.buf.definition, o) -- go to definition
				vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, o) -- idk what this does
			end,
		})
   end,

}
