# dotfiles

## Overview

- neovim ([submodule](https://github.com/JxNov/nvim))
- tmux
- zsh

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
cd ~/.config/nvim
```

```bash
dotfiles submodule update # clones the submodule nvim which may not happen automatically
```

3. setup zsh environment

```bash
chmod +x ~/.dotfiles/script/zsh_env
```

```bash
~/.dotfiles/script/zsh_env
```

## Usage

Once setup, useful commands include:

```bash
dotfiles status
dotfiles add <filename> # add a new dotfile
dotfiles add -u # add unstaged files
```

## Author

JxNov - M.D. Nguyen
