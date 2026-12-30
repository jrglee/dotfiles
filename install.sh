#!/usr/bin/env bash
# Links these dotfiles into the home folder. Safe to run again.
# Existing files are moved aside, never overwritten.
# Preview without changing anything: ./install.sh debug

[ $# -eq 1 ] && [[ "$1" == "debug" ]] && debug=echo

SCRIPTPATH="$(cd "$(dirname "$0")" && pwd)" || exit 1

# link <file in repo> <destination>
link() {
  local src="$SCRIPTPATH/$1" dest="$2"

  if [ -L "$dest" ]; then
    [ "$(readlink "$dest")" = "$src" ] && return
    $debug rm "$dest" || return
  elif [ -e "$dest" ]; then
    $debug mv "$dest" "${dest}.old.$(date +%Y%m%d%H%M%S)" || return
  fi

  $debug mkdir -p "$(dirname "$dest")"
  $debug ln -s "$src" "$dest"
}

for file in 'gitconfig' 'gvimrc.after' 'npmrc' 'vimrc.after' 'vimrc.before' 'zshrc.after'
do
  link "$file" "$HOME/.$file"
done

case "$(uname -s)" in
  Darwin)
    link gitconfig.macos "$HOME/.gitconfig.os"
    ;;
  Linux)
    link gitconfig.linux "$HOME/.gitconfig.os"
    ;;
esac

# This repo used to have bash files: remove the broken links they left behind
for file in bash_profile bashrc
do
  dest="$HOME/.$file"
  if [ -L "$dest" ] && [ ! -e "$dest" ] && [[ "$(readlink "$dest")" == */"$file" ]]; then
    $debug rm "$dest"
  fi
done

link nvim "$HOME/.config/nvim"
link ghostty/config.ghostty "$HOME/.config/ghostty/config.ghostty"

if ! git config -f "$HOME/.gitconfig.local" user.email > /dev/null 2>&1; then
  echo "Set this machine's git email:"
  echo "  git config -f ~/.gitconfig.local user.email you@example.com"
fi

if ! grep -qs 'zshrc\.after' "$HOME/.zshrc"; then
  echo "Add this as the last line of ~/.zshrc:"
  echo '  [ -f "$HOME/.zshrc.after" ] && source "$HOME/.zshrc.after"'
fi
