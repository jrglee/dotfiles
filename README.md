# Packages to install

## Homebrew packages

* git
* git-extras
* vim
* macvim
* neovim (tap neovim/neovim)
* hg (for other dev tools)

# Install

Install dotfiles:

    ~/dotfiles/install.sh

Preview first with `~/dotfiles/install.sh debug`. Existing files are moved to
`<name>.old.<date>`.

# Settings for one machine

This repo is public. Emails, work settings and anything private go in these
files, which stay outside it and are all optional except the git email:

| File | For |
| --- | --- |
| `~/.gitconfig.local` | git email, signing keys, work settings |
| `~/.zshrc.local` | environment variables, aliases |
| `~/.config/ghostty/local.ghostty` | font size, shortcuts |
| `~/.config/nvim-local/` | see Neovim below |

Set the git email once per machine:

    git config -f ~/.gitconfig.local user.email you@example.com

Avoid `git config --global` for private settings: it writes to `~/.gitconfig`,
which is a link into this repo.

# Zsh

`zshrc.after` expects Oh My Zsh and is sourced at the end of `~/.zshrc`. It uses
these when installed: mise, zoxide, zsh-autosuggestions, zsh-syntax-highlighting,
and wl-clipboard for `pbcopy` and `pbpaste` on Linux.

# Ghostty

Needs Hack Nerd Font (`brew install --cask ghostty font-hack-nerd-font`).
`Ctrl+Shift+D` and `Ctrl+Shift+E` split, `Ctrl+Shift+H/J/K/L` moves between splits.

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

## Languages

Every machine gets the same plugins, but a language server is only installed
when its toolchain is there. The system provides Node and Python for editor
tooling. Inside a project, the versions in its `mise.toml` take over, so start
Neovim there.

TypeScript, Python, JSON, YAML and Docker need the system Node:

    sudo pacman -S nodejs npm   # Manjaro
    brew install node           # macOS

For the others:

| Language | On machines that use it |
| --- | --- |
| Rust | `rustup component add rust-analyzer` |
| Go | Go in the project's `mise.toml` |
| Swift | Xcode, or a Swift toolchain on Linux |
| Java | Java 25 or newer in the project, then `:MasonInstall jdtls` |
| Scala | Java in the project. Once: `mise x coursier -- nvim`, then `:MetalsInstall` in a Scala file |

Saving a file formats it only with the project's own settings (Prettier, Biome,
ESLint, Ruff, Black, `.editorconfig` and so on). Projects without any are left
alone, except Rust and Go, which use their standard formatter. Java is never
formatted. The rules are in `nvim/lua/plugins/formatting.lua`.
