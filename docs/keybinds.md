# The rule for leader keybinds

the leader key is the `space`

so the rule is:
**`space` + topic letter + action letter**

The first letter is the _group_ (f = find, g = git...). The second is the *action*, ideally its first letter (`ff` = find files, `gb` = git branches).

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
| s     | sessions             | persistence.nvim            |

Keys that do NOT use space: kept because they are native or standard (`gd`, `gD`, `K`, `gcc`, `gc`, `za`/`zR`/`zM`..., `alt + hjkl`, `ctrl + hjkl`, `tab`, `shift + tab`).

---

# f - Find (Snacks.picker)

| shortcut  | action                                        |
| --------- | --------------------------------------------- |
| space f f | find **f**iles                                |
| space f g | **g**rep text in project                      |
| space f w | find **w**ord under cursor / visual selection |
| space f c | find **c**onfig files                         |
| space f k | find **k**eymaps                              |
| space f h | find **h**elp pages                           |
| space f t | find **t**hemes (colorschemes)                |
| space f u | undo tree of current file                     |

# e - Explorer / files

|shortcut|action|
|---|---|
|space e e|open file **e**xplorer|
|space e r|**r**ename current file|

# b - Buffers

| shortcut    | action                                                             |
| ----------- | ------------------------------------------------------------------ |
| tab         | next buffer                                                        |
| shift + tab | previous buffer                                                    |
| space b d   | **d**elete buffer, keep the window open                            |
| Ctrl + s    | save buffer                                                        |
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
| space + b i | Delete invisible buffers                                           |
| space + b o | Delete other buffers except current one                            |
| space + b a | Delete all buffers                                                 |
| space + b D | Delete buffer and window                                           |


# w - Windows / splits

|shortcut|action|
|---|---|
|ctrl + h, j, k, l|move between windows|
|space w v|split **v**ertically|
|space w h|split **h**orizontally|
|space w e|make splits **e**qual|
|space w x|close current split|
|ctrl + arrows|resize (up/down = height, left/right = width)|

# c - Code (LSP, only when available)

| shortcut  | action                                               |
| --------- | ---------------------------------------------------- |
| gd        | go to definition                                     |
| gD        | go to declaration                                    |
| K         | documentation under cursor                           |
| gI        | Go to implementation                                 |
| gY        | Go to type definition                                |
| Ctrl + k  | Signature help                                       |
| space c a | code **a**ctions                                     |
| space c r | **r**ename symbol                                    |
| space c d | line **d**iagnostics                                 |
| space c R | restart the language server                          |
| space c t | Toggle diagnostics menu (Trouble)                    |
| space c T | Toggle diagnostics menu for current buffer (Trouble) |
| space c s | Trouble symbols toggle                               |
| space c L | Location list (Trouble)                              |
| space c Q | Trouble qlist toggle                                 |

# g - Git (lazygit)

| shortcut  | action                                       |
| --------- | -------------------------------------------- |
| space g g | open lazy**g**it                             |
| space g b | pick/switch **b**ranches (via snacks.picker) |

# t - Terminal (snacks)

|shortcut|action|
|---|---|
|space t n|**n**ew terminal window in cwd|
|space t N|**n**ew terminal window in root|
|space t t|**t**oggle terminal|

# n - Notifications (snacks)

|shortcut|action|
|---|---|
|space n h|notification **h**istory|

# u - UI toggles (snacks.toggle)

| shortcut  | action                      |
| --------- | --------------------------- |
| space u l | toggle **l**ine numbers     |
| space u r | toggle **r**elative numbers |
| space u i | toggle **i**ndent guides    |
| space u d | toggle **d**im mode         |
| space u c | toggle LSP diagnostics      |
| space u h | toggle inlay LSP hints      |
# y - yanking (yanky)

| shortcut  | action                          |
| --------- | ------------------------------- |
| space y h | open yanky.nvim yanking history |

# s - sessions (persistence.nvim)

| shortcut  | action                    |
| --------- | ------------------------- |
| space s s | Select session            |
| space s r | Restore last session      |
| space s d | Dont save current session |

---

# Other plugins (no leader)

## mini-move.nvim

|shortcut|action|
|---|---|
|alt + h, j, k, l|move line/selection left, down, up, right|

## mini-comment.nvim

|shortcut|action|
|---|---|
|gcc|toggle comment on current line|
|gc|toggle comment on visual selection|

> [!note] 
> There r more features for gc commands that i need to fully check on [https://github.com/nvim-mini/mini.nvim/blob/main/readmes/mini-comment.md](https://github.com/nvim-mini/mini.nvim/blob/main/readmes/mini-comment.md)

## nvim-ufo (folds)

> [!note] Press `z` and wait with which-key to see the rest. The documentation is very outdated or thats what it resembles to me so i dont recommend going there to check for keybinds and configuration stuff

| shortcut | action                                |
| -------- | ------------------------------------- |
| za / zA  | toggle fold under cursor / all nested |
| zc / zC  | close fold / all nested               |
| zo / zO  | open fold / all nested                |
| zR       | open all folds in file                |
| zM       | close all folds in file               |
| zr       | open folds except kinds               |
| zm       | peek fold lines under cursor          |
## snipe.nvim
| shortcut | action                   |
| -------- | ------------------------ |
| gb       | toggle menu              |
| D        | delete buffer            |
| esc      | cancel                   |
| enter    | enter buffer             |
| V        | open in vertical split   |
| H        | open in horizontal split |

## match.nvim

| shortcut | action                            |
| -------- | --------------------------------- |
| tab      | switch between search and replace |
| esc      | close UI                          |

### search window

| shortcut   | aciton                   |
| ---------- | ------------------------ |
| up arrow   | jump to the prev match   |
| down arrow | jump to the next match   |
| enter      | switch to replace window |

### replace window

| shortcut | aciton                 |
| -------- | ---------------------- |
| enter    | replace all matches    |
| up       | replace previous match |
| down     | replace next match     |
| ctrl - u | undo replacement       |
| ctrl - r | redo replacement       |

---
# misc

## move between windows

| shortcut          | action                                                                  |
| ----------------- | ----------------------------------------------------------------------- |
| ctrl + h, j, k, l | move between windows                                                    |
| ctrl + u          | move the cursor up half the page size and keeping the cursor centered   |
| ctrl + d          | move the cursor down half the page size and keeping the cursor centered |
## window managment

| shortcut   | action                    |
| ---------- | ------------------------- |
| space + wv | Split window vertically   |
| space + wh | Split window horizontally |
| space + we | make splits equal size    |
| space + wx | close current split       |
## duplicate line/selection up and down

| shortcut        | action         |
| --------------- | -------------- |
| alt + shift + j | Copy line down |
| alt + shift + k | Copy line up   |
| alt + shift + j | Copy selection down |
| alt + shift + k | Copy selection up   |

## cursor & selection

| shortcut | action                             |
| -------- | ---------------------------------- |
| df       | Delete word forward                |
| dw       | Delete word backwards              |
| ctrl + a | Select all text from cursor to top |
## increment / decrement

| shortcut | action           |
| -------- | ---------------- |
| +        | Incremenet value |
| -        | Decrement value  |
## comment separators

| shortcut | action                    |
| -------- | ------------------------- |
| gl       | Add a line code separator |
