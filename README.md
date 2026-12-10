```sh
# Debian server: clone the `server` branch into ~/.dotfiles.git, then
git clone --bare -b server https://github.com/luiz0451/dotfiles.git ~/.dotfiles.git
git --git-dir=$HOME/.dotfiles.git --work-tree=$HOME checkout
~/install-debian.sh
```
