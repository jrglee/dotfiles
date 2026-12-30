#!/usr/bin/env bash

[ $# -eq 1 ] && [[ "$1" == "debug" ]] && debug=echo

pushd `dirname $0` > /dev/null
SCRIPTPATH=`pwd`
popd > /dev/null

for file in 'bash_profile' 'bashrc' 'gitconfig' 'gvimrc.after' 'npmrc' 'vimrc.after' 'vimrc.before' 'zshrc.after'
do
  dest="${HOME}/.${file}"

  [ -L "$dest" ] && $debug rm $dest
  [ -f "$dest" ] && $debug mv $dest "${dest}.old"

  $debug ln -s $SCRIPTPATH/$file $dest
done

# Neovim (LazyVim): link the whole folder
$debug mkdir -p "$HOME/.config"
dest="$HOME/.config/nvim"
if [ -L "$dest" ]; then
  $debug rm "$dest"
elif [ -e "$dest" ]; then
  $debug mv "$dest" "${dest}.old.$(date +%Y%m%d%H%M%S)"
fi
$debug ln -s "$SCRIPTPATH/nvim" "$dest"
