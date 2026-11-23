# vim-config

My vim configuration (`.vimrc` + vim-plug bootstrap).

## Install

```sh
git clone https://github.com/Hanoch-Desk/vim-config.git ~/dotfiles/vim
ln -sf ~/dotfiles/vim/vimrc ~/.vimrc
mkdir -p ~/.vim/autoload
cp ~/dotfiles/vim/autoload/plug.vim ~/.vim/autoload/
vim            # 首次打开自执行 :PlugInstall
