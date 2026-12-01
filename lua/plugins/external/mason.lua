--[[
		mason.nvim: package manager for servers/tools. downloads the binaries and deps into Neovim's own folder, so no system installs.
		and puts them on the top of the PATH of neovim.
--]]

return {
	"mason-org/mason.nvim" ,
	priority = 500,
	lazy = false,
	opts = {
		ui = {
			icons = {
            package_installed = " ",
            package_pending = "󰚰 ",
				package_uninstalled = " ",
			},
		},
	},
}
