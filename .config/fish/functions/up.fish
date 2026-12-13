function up --description 'Update what lives outside the dotfiles'
    set -l failed
    set -l log ~/.local/state/nvim/nvim-pack.log
    set -l before 0
    test -f $log; and set before (wc -c <$log | string trim)

    if test (uname) = Darwin
        echo '==> Homebrew'
        brew update; and brew upgrade; or set -a failed brew
    else if test -x ~/install-debian.sh
        echo '==> Tools (~/install-debian.sh)'
        ~/install-debian.sh; or set -a failed tools
    end

    echo \n'==> Neovim plugins and parsers'
    nvim --headless '+lua vim.pack.update(nil, { force = true })' \
        "+lua require('nvim-treesitter').update():wait(300000)" +qa; or set -a failed nvim
    test -f $log; and tail -c +(math $before + 1) $log

    if set -q failed[1]
        echo \n(set_color red)'failed:'(set_color normal) (string join ', ' $failed)
        return 1
    end
    echo \n(set_color green)'everything up to date'(set_color normal)
end
