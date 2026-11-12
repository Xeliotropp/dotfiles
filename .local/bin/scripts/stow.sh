#!/bin/bash

echo -e "Stow or restow ~/.local and ~/.config? It will affect only ~/.local/share, ~/.local/bin and ~/.config \nOptions\n[1]: It will stow for the first time\n[2]: It will restow"
read x

if [[ $x == 1 ]]; then
  cd ~/dotfiles/.local/
  stow -S -t ~/.local/bin bin
  stow -S -t ~/.local/share share 
  cd ~/dotfiles
  stow -S -t ~/.config config
  echo "Success!"
  elif [[ $x == 2 ]]; then
    cd ~/dotfiles/.local/
    stow -R -t ~/.local/bin bin
    stow -R -t ~/.local/share share 
    cd ~/dotfiles
    stow -R -t ~/.config config
    echo "Success!"
fi


