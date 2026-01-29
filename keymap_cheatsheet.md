# Neovim Keymap Cheatsheet

This cheatsheet is designed to help you learn the keybindings for your Neovim setup, starting from the basics of Vim and progressing to the specific plugins you have configured.

## Part 1: Vim Fundamentals

These are the absolute basics of Vim that you should learn first.

### Modes

Vim is a modal editor. This means that the editor behaves differently depending on which mode you are in.

*   **Normal Mode:** The default mode. Used for navigation and manipulation of text. You can get to Normal mode by pressing `<Esc>`.
*   **Insert Mode:** Used for typing text.
*   **Visual Mode:** Used for selecting text. You can enter Visual mode from Normal mode by pressing `v` (character-wise selection), `V` (line-wise selection), or `<C-v>` (block-wise selection).
*   **Command-line Mode:** Used for running commands. You can enter Command-line mode from Normal mode by pressing `:`.

### Basic Navigation (Normal Mode)

*   `h`: Move left
*   `j`: Move down
*   `k`: Move up
*   `l`: Move right
*   `w`: Move to the beginning of the next word
*   `b`: Move to the beginning of the previous word
*   `e`: Move to the end of the current word
*   `0`: Move to the beginning of the line
*   `^`: Move to the first non-whitespace character of the line
*   `$`: Move to the end of the line
*   `gg`: Go to the first line of the file
*   `G`: Go to the last line of the file

### Entering Insert Mode

*   `i`: Insert before the cursor
*   `a`: Append after the cursor
*   `I`: Insert at the beginning of the line
*   `A`: Append at the end of the line
*   `o`: Open a new line below the current line and enter insert mode
*   `O`: Open a new line above the current line and enter insert mode

### Editing Text (Normal Mode)

*   `d`: Delete. Can be combined with motions.
    *   `dd`: Delete the current line
    *   `dw`: Delete from the cursor to the beginning of the next word
    *   `d$`: Delete from the cursor to the end of the line
*   `c`: Change. Similar to delete, but enters insert mode after deleting.
    *   `cc`: Change the current line
    *   `cw`: Change from the cursor to the beginning of the next word
*   `x`: Delete the character under the cursor
*   `y`: Yank (copy). Can be combined with motions.
    *   `yy`: Yank the current line
    *   `yw`: Yank from the cursor to the beginning of the next word
*   `p`: Paste after the cursor
*   `P`: Paste before the cursor

### Undo and Redo

*   `u`: Undo the last change
*   `<C-r>`: Redo the last change

### Saving and Quitting (Command-line Mode)

*   `:w`: Save the current file
*   `:q`: Quit the current file
*   `:wq`: Save and quit
*   `:q!`: Quit without saving

## Part 2: Your Custom Keymappings

These keymappings are specific to your Neovim configuration. The `<leader>` key is set to `space`.

### Core Keymaps

| Keybinding      | Description                               |
| --------------- | ----------------------------------------- |
| `jk` (Insert)   | Exit insert mode                          |
| `<leader>nh`    | Clear search highlights                   |
| `<leader>+`     | Increment number                          |
| `<leader>-`     | Decrement number                          |

### Window Management

| Keybinding      | Description                     |
| --------------- | ------------------------------- |
| `<leader>sv`    | Split window vertically         |
| `<leader>sh`    | Split window horizontally       |
| `<leader>se`    | Make splits equal size          |
| `<leader>sx`    | Close current split             |
| `<leader>sm`    | Maximize/minimize a split       |

### Tab Management

| Keybinding      | Description                       |
| --------------- | --------------------------------- |
| `<leader>to`    | Open new tab                      |
| `<leader>tx`    | Close current tab                 |
| `<leader>tn`    | Go to next tab                    |
| `<leader>tp`    | Go to previous tab                |
| `<leader>tf`    | Open current buffer in new tab    |

### File Explorer (NvimTree)

| Keybinding      | Description                               |
| --------------- | ----------------------------------------- |
| `<leader>ee`    | Toggle file explorer                      |
| `<leader>ef`    | Toggle file explorer on current file      |
| `<leader>ec`    | Collapse file explorer                    |
| `<leader>er`    | Refresh file explorer                     |

### Fuzzy Finding (Telescope)

| Keybinding      | Description                     |
| --------------- | ------------------------------- |
| `<leader>ff`    | Fuzzy find files in cwd         |
| `<leader>fr`    | Fuzzy find recent files         |
| `<leader>fs`    | Find string in cwd              |
| `<leader>fc`    | Find string under cursor in cwd |
| `<leader>ft`    | Find todos                      |
| `<leader>fk`    | Find keymaps                    |

### LSP (Language Server Protocol)

| Keybinding      | Description                               |
| --------------- | ----------------------------------------- |
| `gR`            | Show LSP references                       |
| `gD`            | Go to declaration                         |
| `gd`            | Show LSP definitions                      |
| `gi`            | Show LSP implementations                  |
| `gt`            | Show LSP type definitions                 |
| `<leader>ca`    | See available code actions                |
| `<leader>rn`    | Smart rename                              |
| `<leader>D`     | Show buffer diagnostics                   |
| `<leader>d`     | Show line diagnostics                     |
| `[d`            | Go to previous diagnostic                 |
| `]d`            | Go to next diagnostic                     |
| `K`             | Show documentation for what is under cursor |
| `<leader>rs`    | Restart LSP                               |

### Git (Gitsigns)

| Keybinding      | Description           |
| --------------- | --------------------- |
| `]h`            | Next Hunk             |
| `[h`            | Prev Hunk             |
| `<leader>hs`    | Stage hunk            |
| `<leader>hr`    | Reset hunk            |
| `<leader>hS`    | Stage buffer          |
| `<leader>hR`    | Reset buffer          |
| `<leader>hu`    | Undo stage hunk       |
| `<leader>hp`    | Preview hunk          |
| `<leader>hb`    | Blame line            |
| `<leader>hB`    | Toggle line blame     |
| `<leader>hd`    | Diff this             |
| `<leader>hD`    | Diff this ~           |
| `ih` (o, x)     | Gitsigns select hunk  |

### Formatting (Conform)

| Keybinding      | Description                               |
| --------------- | ----------------------------------------- |
| `<leader>mp`    | Format file or range (in visual mode)     |

### Linting (nvim-lint)

| Keybinding      | Description                     |
| --------------- | ------------------------------- |
| `<leader>l`     | Trigger linting for current file |

### Trouble

| Keybinding      | Description                       |
| --------------- | --------------------------------- |
| `<leader>xw`    | Open trouble workspace diagnostics |
| `<leader>xd`    | Open trouble document diagnostics |
| `<leader>xq`    | Open trouble quickfix list        |
| `<leader>xl`    | Open trouble location list        |
| `<leader>xt`    | Open todos in trouble             |

### Substitute

| Keybinding      | Description                     |
| --------------- | ------------------------------- |
| `<leader>r`     | Substitute with motion          |
| `<leader>rr`    | Substitute line                 |
| `<leader>R`     | Substitute to end of line       |
| `<leader>r` (x) | Substitute in visual mode       |

### Flash

| Keybinding | Description           |
| ---------- | --------------------- |
| `s`        | Flash                 |
| `S`        | Flash Treesitter      |
| `r` (o)    | Remote Flash          |
| `R` (o, x) | Treesitter Search     |
| `<c-s>` (c)| Toggle Flash Search   |

### Treesitter Text Objects

This plugin provides text objects based on the treesitter syntax tree.

#### Selection

| Keybinding | Description                               |
| ---------- | ----------------------------------------- |
| `a=`       | Select outer part of an assignment        |
| `i=`       | Select inner part of an assignment        |
| `l=`       | Select left hand side of an assignment    |
| `r=`       | Select right hand side of an assignment   |
| `a:`       | Select outer part of an object property   |
| `i:`       | Select inner part of an object property   |
| `l:`       | Select left part of an object property    |
| `r:`       | Select right part of an object property   |
| `aa`       | Select outer part of a parameter/argument |
| `ia`       | Select inner part of a parameter/argument |
| `ai`       | Select outer part of a conditional        |
| `ii`       | Select inner part of a conditional        |
| `al`       | Select outer part of a loop               |
| `il`       | Select inner part of a loop               |
| `af`       | Select outer part of a function call      |
| `if`       | Select inner part of a function call      |
| `am`       | Select outer part of a method/function definition |
| `im`       | Select inner part of a method/function definition |
| `ac`       | Select outer part of a class              |
| `ic`       | Select inner part of a class              |

#### Swapping

| Keybinding      | Description                               |
| --------------- | ----------------------------------------- |
| `<leader>na`    | swap parameters/argument with next        |
| `<leader>n:`    | swap object property with next            |
| `<leader>nm`    | swap function with next                   |
| `<leader>pa`    | swap parameters/argument with prev        |
| `<leader>p:`    | swap object property with prev            |
| `<leader>pm`    | swap function with previous               |

#### Movement

| Keybinding | Description                     |
| ---------- | ------------------------------- |
| `]f`       | Next function call start        |
| `]m`       | Next method/function def start  |
| `]c`       | Next class start                |
| `]i`       | Next conditional start          |
| `]l`       | Next loop start                 |
| `]s`       | Next scope                      |
| `]z`       | Next fold                       |
| `]F`       | Next function call end          |
| `]M`       | Next method/function def end    |
| `]C`       | Next class end                  |
| `]I`       | Next conditional end            |
| `]L`       | Next loop end                   |
| `[f`       | Prev function call start        |
| `[m`       | Prev method/function def start  |
| `[c`       | Prev class start                |
| `[i`       | Prev conditional start          |
| `[l`       | Prev loop start                 |
| `[F`       | Prev function call end          |
| `[M`       | Prev method/function def end    |
| `[C`       | Prev class end                  |
| `[I`       | Prev conditional end            |
| `[L`       | Prev loop end                   |
| `;`        | Repeat last move                |
| `,`        | Repeat last move opposite       |

### Other

| Keybinding      | Description                     |
| --------------- | ------------------------------- |
| `<leader>lg`    | Open lazy git                   |
| `<leader>wr`    | Restore session for cwd         |
| `<leader>ws`    | Save session for auto session root dir |
| `]t`            | Next todo comment               |
| `[t`            | Previous todo comment           |