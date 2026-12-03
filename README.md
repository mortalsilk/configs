# Editor and terminal configs

This repository keeps configuration snapshots for Vim, Neovim with LazyVim, Ranger, tmux, Sublime Text, and Geany. The paths below show where each file belongs. The `nvim/` and `ranger/` directories are copies of the live configuration directories.

## tmux

The active tmux file is [`.tmux.conf`](.tmux.conf) at `~/.tmux.conf`.

- `Ctrl-b` followed by `v` splits the current pane into left and right panes.
- `Ctrl-b` followed by `h` splits the current pane into top and bottom panes.
- The original `Ctrl-b %` and `Ctrl-b "` split keys are retained.
- Every split opens the new pane in the current pane's working directory.
- Mouse support is enabled.

[`tmux/tmux.conf`](tmux/tmux.conf) is a separate copy of `~/.config/tmux/tmux.conf`. It sets `tmux-256color`, enables RGB terminal features with a `Tc` fallback for 256-color terminals, and enables the mouse. The live tmux server was reloaded from `~/.tmux.conf`, so the XDG file's color settings are documented here as a separate configuration file.

## Ranger

The [`ranger/`](ranger/) directory maps to `~/.config/ranger/`.

- [`commands.py`](ranger/commands.py) overrides `:terminal` to open Konsole in Ranger's current directory.
- [`rc.conf`](ranger/rc.conf) enables file previews and uses Ranger's built-in plain-text preview instead of an external preview script.
- [`rifle.conf`](ranger/rifle.conf) opens text files and common text-like extensions with Neovim. It puts Okular first for PDFs. The rest of the file retains Ranger's packaged opening rules.

## Neovim and LazyVim

The [`nvim/`](nvim/) directory maps to `~/.config/nvim/`. [`init.lua`](nvim/init.lua) loads [`lua/config/lazy.lua`](nvim/lua/config/lazy.lua), which bootstraps `lazy.nvim`, loads LazyVim and local plugins, checks for plugin updates without notifying, and disables several unused built-in runtime plugins. [`lazy-lock.json`](nvim/lazy-lock.json) records the installed plugin revisions.

- [`lazyvim.json`](nvim/lazyvim.json) enables the Java, Python, and TypeScript extras.
- [`lua/config/options.lua`](nvim/lua/config/options.lua) sets tab stops, shift width, and soft tab width to four columns and inserts spaces instead of tab characters.
- [`lua/plugins/colorscheme.lua`](nvim/lua/plugins/colorscheme.lua) loads the GitHub light high-contrast color scheme.
- [`lua/plugins/dashboard.lua`](nvim/lua/plugins/dashboard.lua) replaces the startup banner with the compact `MAHDI/ACC` art.
- [`lua/plugins/emmet.lua`](nvim/lua/plugins/emmet.lua) enables the Emmet language server for HTML, CSS, SCSS, Less, JSX, TSX, Vue, Svelte, and Astro.
- [`lua/plugins/wakatime.lua`](nvim/lua/plugins/wakatime.lua) loads WakaTime at startup.
- [`lua/plugins/smear_cursor.lua`](nvim/lua/plugins/smear_cursor.lua) enables Smear Cursor's terminal cursor trail with its default options.
- [`lua/plugins/whisk.lua`](nvim/lua/plugins/whisk.lua) loads Whisk after startup for smooth scrolling. Its cursor animation and cursor-motion keymaps are disabled so Smear Cursor handles cursor effects. Whisk's automatic setup is disabled so lazy.nvim configures it once.
- [`.neoconf.json`](nvim/.neoconf.json) enables Neodev library and plugin support plus `lua_ls` in Neoconf.
- [`stylua.toml`](nvim/stylua.toml) formats Lua with two-space indentation and a 120-column width.
- [`lua/config/keymaps.lua`](nvim/lua/config/keymaps.lua) makes `Ctrl-/` open the terminal in the directory highlighted in the Snacks explorer. When the explorer is closed, it uses the project root. `Ctrl-_` is mapped the same way for terminals that send that keycode.
- [`lua/config/autocmds.lua`](nvim/lua/config/autocmds.lua) contains no local overrides. [`lua/plugins/example.lua`](nvim/lua/plugins/example.lua) is a disabled sample.

## Legacy Vim and Neovim files

[`.vimrc`](.vimrc) is a Windows-oriented Vim configuration. It sources Vim's example config, maximizes the GUI, uses the Fixedsys font and torte theme, enables highlighted incremental search and the unnamed clipboard, and uses four-space indentation. Insert-mode mappings complete braces. For C++ files, `F9` saves and compiles with `g++ -std=c++14`, `F10` runs the built program, and `Ctrl-c` toggles line comments. Absolute line numbers stay on while relative line numbers toggle with editing and focus. A custom diff expression calls Vim's bundled diff program.

[`init.vim`](init.vim) is a separate older Neovim configuration. It enables line numbers, four-space indentation, mouse input, and vim-airline through vim-plug. The active LazyVim setup uses `nvim/init.lua` instead.

## Sublime Text

- [`cp.sublime-build`](cp.sublime-build) is a Windows C++17 build for `g++.exe`. Its command compiles the current file and runs the executable using `input.txt` and `output.txt` redirection.
- [`cpconfiglinux.sublime-build`](cpconfiglinux.sublime-build) is a Linux C/C++14 build. The main command compiles with `-Wall` and runs the executable. Its `Run` variant compiles and runs without `-Wall`.

## Geany

[`geany.css`](geany.css) is a custom GTK stylesheet for Geany. It defines a dark gray interface with white text, a green `#2eb37b` accent, widget and state styling, and ripple animations. The CSS file contains the full selector-level settings.
