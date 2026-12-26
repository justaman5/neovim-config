# neovim-config
My configuration and plugins for Neovim using [lazy.nvim](https://lazy.folke.io/) as my plugins manager.
Compared to other public configs like [LazyVim](https://www.lazyvim.org/) that add a bunch of plugins and options, mine is very minimal
cause I like to keep it that way, and only add what I actually need.
And for stuff like this I like keeping it organized in my way so It's easier to modify stuff in the future.

## Requirements
* must have any nerd font installed (mine is FiraCode nerd font)
* for some plugins (like snacks.image) you must be running neovim inside a terminal that supports the kitty image protocol (mine is ghostty)
* must have the following packages in your `PATH`:
    * git
    * lazygit for the lazygit.nvim plugin.
    * a projects folder (optional, configure the projects folder path in `lua/config/projects.lua`).
    * obsidian vaults (optional, configure the vaults path in `lua/config/obsidian.lua`).
    * a clipboard manager like wl-clipboard for wayland.
    * imagemagick for the image plugins to easily display images of different filetypes.
    * ripgrep for text patterns searches.
    * fd-find for fast files searches.
    * a `C` compiler for compiling the parsers downloaded by `nvim-treesitter` plugin.
* must have a modern version of neovim (i think around 0.10+ or 0.11+ is fine)
* optional: have a terminal and screen that supports 24-bit colors for proper gradients display.

## Extras

* read [keybinds.md](docs/keybinds.md) for keybinds.
* read [plugins.md](docs/plugins.md) for the list of active plugins + plugins I want to install in the future.

## Showcase

| Start screen | Code editing |
| --- | --- |
| ![Start screen](showcase/start-screen.png) | ![Editor](showcase/editor.png) |

| Code editing | Split and autocomplete |
| --- | --- |
| ![Code editing](showcase/code-editing.png) | ![Split and autocomplete](showcase/split-and-autocomplete.png) |

## License

MIT License
