# dotfiles

## Overview

- neovim ([submodule](https://github.com/JxNov/nvim))
- tmux
- zsh

## Neovim setup

### Requirements

- Neovim >= 0.9.0 (needs to be built with LuaJIT)
- Git >= 2.19.0 (for partial clones support)
- A [Nerd Font](https://www.nerdfonts.com/) (v3.0 or greater) (optional, but needed to display some icons)
- [lazygit](https://github.com/jesseduffield/lazygit) (optional)
- A C compiler for `nvim-treesitter`. See [here](https://github.com/nvim-treesitter/nvim-treesitter#requirements)
- For [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) (optional)
  - Live grep: [ripgrep](https://github.com/BurntSushi/ripgrep)
  - Find files: [fd](https://github.com/sharkdp/fd)
- A terminal that supports true color and undercurl:
  - [kitty](https://github.com/kovidgoyal/kitty) (Linux & macOS)
  - [wezterm](https://github.com/wez/wezterm) (Linux, macOS & Windows)
  - [alacritty](https://github.com/alacritty/alacritty) (Linux, macOS & Windows)
  - [Windows Terminal](https://github.com/microsoft/terminal) (Windows)

### Installation

The Neovim configuration is managed as a git submodule. After setting up the dotfiles (see Setup section below), the nvim config will be automatically cloned to `~/.config/nvim`.

To update the Neovim configuration to the latest version:

```bash
dotfiles submodule update --remote .config/nvim
dotfiles add .config/nvim
dotfiles commit -m "Update nvim submodule"
```

## Setup

1. Clone the repository

```bash
cd ~
```

```bash
git clone --bare https://github.com/JxNov/dotfiles.git .dotfiles
```

2. Include dotfiles alias in .bashrc / .zshrc

```bash
echo alias dotfiles=\'git --git-dir='$HOME'/.dotfiles --work-tree='$HOME'\' >> .bashrc
```

```bash
source ~/.bashrc
```

```bash
dotfiles config status.showUntrackedFiles no # don't track files noting $HOME work-tree
```

```bash
dotfiles checkout # populates dotfiles to their respective locations
```

```bash
dotfiles submodule update --init --remote # initializes and clones the submodule nvim from main branch
```

3. Setup Zsh environment (optional)

If you want to use XDG Base Directory specification for zsh configuration, add the following to your `~/.zshenv`:

```bash
# >>> zsh-xdg >>>
if [[ -z "$XDG_CONFIG_HOME" ]]; then
    export XDG_CONFIG_HOME="$HOME/.config"
fi

if [[ -d "$XDG_CONFIG_HOME/zsh" ]]; then
    export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
fi
# <<< zsh-xdg <<<
```

Or run this one-liner to add it automatically:

```bash
cat <<'EOF' >> ~/.zshenv

# >>> zsh-xdg >>>
if [[ -z "$XDG_CONFIG_HOME" ]]; then
    export XDG_CONFIG_HOME="$HOME/.config"
fi

if [[ -d "$XDG_CONFIG_HOME/zsh" ]]; then
    export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
fi
# <<< zsh-xdg <<<
EOF
```

Then restart your terminal or run `source ~/.zshenv` to apply changes.

## Usage

Once setup, useful commands include:

```bash
dotfiles status
dotfiles add <filename> # add a new dotfile
dotfiles add -u # add unstaged files
```

## Author

JxNov - M.D. Nguyen
