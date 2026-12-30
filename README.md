# Packages to install

## Homebrew packages

* git
* git-extras
* bash
* bash-completion
* bash-git-prompt
* vim
* macvim
* neovim (tap neovim/neovim)
* hg (for other dev tools)

# Install

Install dotfiles:

    ~/dotfiles/install.sh

# Vim plugins

* `git@github.com:bling/vim-airline.git`
* `git@github.com:tfnico/vim-gradle.git`
* `git@github.com:airblade/vim-gitgutter.git`
* `git@github.com:kien/rainbow_parentheses.vim.git`

# Neovim

`nvim/` is a [LazyVim](https://www.lazyvim.org) config, linked to `~/.config/nvim`.

Needs: neovim, git, a C compiler, tree-sitter-cli, ripgrep, fd, fzf, lazygit, a
Nerd Font, and wl-clipboard on Linux with Wayland.

Settings for one machine go outside this repo. Both files are optional:

* `~/.config/nvim-local/init.lua`: options and keymaps, runs last
* `~/.config/nvim-local/plugins.lua`: returns a list of lazy.nvim plugin specs
