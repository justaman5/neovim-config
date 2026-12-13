# neovim-config
My configuration and plugins for neovim using lazy.nvim as my plugins manager.

## Requirements
* must have any nerd font installed (mine is FiraCode nerd font)
* for some plugins (like snacks.image) you must be running neovim inside a terminal that supports the kitty image protocol (mine is ghostty)
* must have the following packages in your `PATH`:
    * git
    * lazygit
    * obsidian vaults (optional, configure the vaults path in `lua/config/obsidian.lua`)
    * a clipboard manager like wl-clipboard for wayland
    * imagemagick for some plugins to display properly images
    * GNU grep, ripgrep for text matching
* must have a modern version of neovim (i think around 0.10+ or 0.11+ is fine)

## List of active plugins
* external
	* mason-tools.nvim
	* mason.nvim
* lsp
	* blink-cmp
	* lazydev.nvim
	* mason-lpsconfig.nvim
	* nvim-lpsconfig
	* trouble.nvim
* treesitter.nvim
    * treesitter-context
    * render-markdown.lua
    * nvim-ufo.nvim
* lazygit.nvim
* bufferline.nvim
* grapple.nvim
* snipe.nvim
* mini-move.nvim
* mini-comment.nvim
* match.nvim
* colorizer.nvim
* lualine.nvim
* noice.nvim
* yanky.nvim
* persistence.nvim
* which-key.nvim
* todo-comments.nvim
* satellite.nvim
* obsidian.nvim
* snacks
    * picker
    * explorer
    * dashboard
    * image
    * bigfile
    * bufdelete
    * inden
    * input
    * notifier
    * quickfile
    * git
    * scope
    * scroll
    * statuscolumn
    * words
    * terminal
    * toggle
    * dim

## Plugins I want to install in the future
* dap.nvim
	* dap-ui.nvim
	* dap-virtual-text.nvim
* treesitter-plugins
    * flash.nvim (?)
    * treesitter-textobjects.lua (?)
    * treesitter-textobjects.lua (?)


## Group index

| group | meaning              | plugin / source             |
| ----- | -------------------- | --------------------------- |
| f     | **f**ind             | Snacks.picker               |
| e     | **e**xplorer / files | Snacks                      |
| b     | **b**uffers          | Snacks, BufferLine, Grapple |
| w     | **w**indows          | native                      |
| c     | **c**ode             | LSP                         |
| g     | **g**it              | Snacks, Lazygit             |
| t     | **t**erminal         | Snacks                      |
| u     | **u**i toggles       | Snacks.toggle               |
| n     | **n**otifications    | Snacks                      |
| y     | yanking              | yanky.nvim                  |

Keys that do NOT use space (kept because they are native or standard): `gd`, `gD`, `K`, `gcc`, `gc`, `za`/`zR`/`zM`..., `alt + hjkl`, `ctrl + hjkl`, `tab`, `shift + tab`.

---

### f - Find (Snacks.picker)

| shortcut  | action                                        |
| --------- | --------------------------------------------- |
| space f f | find **f**iles                                |
| space f g | **g**rep text in project                      |
| space f w | find **w**ord under cursor / visual selection |
| space f c | find **c**onfig files                         |
| space f k | find **k**eymaps                              |
| space f h | find **h**elp pages                           |
| space f t | find **t**hemes (colorschemes)                |

### e - Explorer / files

|shortcut|action|
|---|---|
|space e e|open file **e**xplorer|
|space e r|**r**ename current file|

### b - Buffers

| shortcut    | action                                                             |
| ----------- | ------------------------------------------------------------------ |
| tab         | next buffer                                                        |
| shift + tab | previous buffer                                                    |
| space b d   | **d**elete buffer, keep the window open                            |
| space b x   | close buffer (`:bdelete`)                                          |
| space b h   | **h**ome: open Snacks.dashboard (fails if there are unsaved files) |
| space + b t | Toggle tag on current buffer                                       |
| space + b m | Toggle tags menu (grapple.nvim)                                    |
| space + b 1 | Go to first buffer on grapple's tag list                           |
| space + b 2 | Go to second buffer on grapple's tag list                          |
| space + b 3 | Go to third buffer on grapple's tag list                           |
| space + b 4 | Go to fourth buffer on grapple's tag list                          |
| space + b n | Cycle forward to the next tagged buffer                            |
| space + b p | Cycle backwards to the previous tagged buffer                      |
| space + b r | Move the tab buffer to the right                                   |
| space + b l | Move the tab buffer to the left                                    |
| space + b f | Open match.nvim menu for find and replace                          |


### w - Windows / splits

|shortcut|action|
|---|---|
|ctrl + h, j, k, l|move between windows|
|space w v|split **v**ertically|
|space w h|split **h**orizontally|
|space w e|make splits **e**qual|
|space w x|close current split|
|ctrl + arrows|resize (up/down = height, left/right = width)|

### c - Code (LSP, only when available)

| shortcut  | action                                               |
| --------- | ---------------------------------------------------- |
| gd        | go to definition                                     |
| gD        | go to declaration                                    |
| K         | documentation under cursor                           |
| space c a | code **a**ctions                                     |
| space c r | **r**ename symbol                                    |
| space c d | line **d**iagnostics                                 |
| space c R | restart the language server                          |
| space c t | Toggle diagnostics menu (Trouble)                    |
| space c T | Toggle diagnostics menu for current buffer (Trouble) |
| space c s | Trouble symbols toggle                               |
| space c L | Location list (Trouble)                              |
| space c Q | Trouble qlist toggle                                 |

### g - Git (lazygit)

| shortcut  | action                                       |
| --------- | -------------------------------------------- |
| space g g | open lazy**g**it                             |
| space g b | pick/switch **b**ranches (via snacks.picker) |

### t - Terminal (snacks)

|shortcut|action|
|---|---|
|space t n|**n**ew terminal window|
|space t t|**t**oggle terminal|

### n - Notifications (snacks)

|shortcut|action|
|---|---|
|space n h|notification **h**istory|

### u - UI toggles (snacks.toggle)

| shortcut  | action                      |
| --------- | --------------------------- |
| space u l | toggle **l**ine numbers     |
| space u r | toggle **r**elative numbers |
| space u i | toggle **i**ndent guides    |
| space u d | toggle **d**im mode         |
### y - yanking (yanky)

| shortcut  | action                          |
| --------- | ------------------------------- |
| space y h | open yanky.nvim yanking history |


---

## Other plugins (no leader)

### mini-move.nvim

|shortcut|action|
|---|---|
|alt + h, j, k, l|move line/selection left, down, up, right|

### mini-comment.nvim

|shortcut|action|
|---|---|
|gcc|toggle comment on current line|
|gc|toggle comment on visual selection|

> [!note] Note
> There r more features for gc commands that i need to fully check on [https://github.com/nvim-mini/mini.nvim/blob/main/readmes/mini-comment.md](https://github.com/nvim-mini/mini.nvim/blob/main/readmes/mini-comment.md)

### nvim-ufo (folds)

> [!note] Note
> Press `z` and wait with which-key to see the rest. The documentation is very outdated or thats what it resembles to me so i dont recommend going there to check for keybinds and configuration stuff

| shortcut | action                                |
| -------- | ------------------------------------- |
| za / zA  | toggle fold under cursor / all nested |
| zc / zC  | close fold / all nested               |
| zo / zO  | open fold / all nested                |
| zR       | open all folds in file                |
| zM       | close all folds in file               |
| zr       | open folds except kinds               |
| zm       | peek fold lines under cursor          |
### snipe.nvim
| shortcut      | action                       |
| ------------- | ---------------------------- |
| gb            | toggle menu                  |
| delete buffer | D                            |
| esc           | cancel                       |
| enter         | enter buffer                 |
| V             | open in vertical split       |
| H             | open in horizontal split     |

### match.nvim

| shortcut | action                            |
| -------- | --------------------------------- |
| tab      | switch between search and replace |
| esc      | close UI                          |

#### search window

| shortcut   | aciton                   |
| ---------- | ------------------------ |
| up arrow   | jump to the prev match   |
| down arrow | jump to the next match   |
| enter      | switch to replace window |

#### replace window

| shortcut | aciton                 |
| -------- | ---------------------- |
| enter    | replace all matches    |
| up       | replace previous match |
| down     | replace next match     |
| ctrl - u | undo replacement       |
| ctrl - r | redo replacement       |

---
## custom overrides

### move between windows

| shortcut          | action                                                                  |
| ----------------- | ----------------------------------------------------------------------- |
| ctrl + h, j, k, l | move between windows                                                    |
| ctrl + u          | move the cursor up half the page size and keeping the cursor centered   |
| ctrl + d          | move the cursor down half the page size and keeping the cursor centered |
### window managment

| shortcut   | action                    |
| ---------- | ------------------------- |
| space + wv | Split window vertically   |
| space + wh | Split window horizontally |
| space + we | make splits equal size    |
| space + wx | close current split       |
### Duplicate current line down / up in Normal mode

| shortcut           | action         |
| ------------------ | -------------- |
| alt + shift + down | Copy line down |
| alt + shift + up   | Copy line up   |
### Duplicate selected lines down / up in Visual mode

| shortcut           | action              |
| ------------------ | ------------------- |
| alt + shift + down | Copy selection down |
| alt + shift + up   | Copy selection up   |
