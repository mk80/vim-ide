#!/bin/bash

# notes
#   git clone https://github.com/VundleVim/Vundle.vim ~/.vim/bundle/Vundle.vim
#   git clone https://github.com/dense-analysis/ale.git ~/.vim/bundle/dense-analysis/ale
#   git clone https://github.com/nvie/vim-flake8.git ~/.vim/bundle/nvie/vim-flake8

echo "Setup vimrc"

if [ -f "~/.vimrc" ]; then
    cp ~/.vimrc ~/vimrc_backup
fi

cp vimrc ~/.vimrc

mkdir -p ~/.vim/bundle

git clone https://github.com/VundleVim/Vundle.vim ~/.vim/bundle/Vundle.vim
git clone https://github.com/dense-analysis/ale.git ~/.vim/bundle/dense-analysis/ale
git clone https://github.com/nvie/vim-flake8.git ~/.vim/bundle/nvie/vim-flake8

sudo apt-get install -y flake8

git clone https://github.com/gosukiwi/vim-atom-dark.git ~/Documents/vim-atom-dark

mkdir -p ~/.vim/colors
cp ~/Documents/vim-atom-dark/colors/*.vim ~/.vim/colors/

vim +PluginInstall +qall

echo "vim python ide setup complete"

exit
