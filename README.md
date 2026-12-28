# My Neovim Config

- Inspired by Nvchad, lightly inspired by kickstart.nvim

# Requirements
- Neovim 0.12+ (plugins are managed by the built-in `vim.pack`)
- `git`; `make` and a C compiler for native builds
- `tree-sitter` CLI (parsers), `rg` (live grep), `lazygit`

# Plugins
The plugin list is in `lua/pack.lua`, and exact versions are pinned in `nvim-pack-lock.json`.
```vim
:lua vim.pack.update()                          " update, :w to confirm
:lua vim.pack.update(nil, { offline = true })   " view installed plugins
```

# Install
```shell
git clone https://github.com/bob-pham/NeovimConfig "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim
```

# Uninstall
```shell
# Linux / Macos (unix)
rm -rf ~/.config/nvim
rm -rf ~/.local/state/nvim
rm -rf ~/.local/share/nvim
```
