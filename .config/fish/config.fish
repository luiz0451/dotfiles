# PATH and environment for every shell, then interactive setup.
test -x /opt/homebrew/bin/brew; and /opt/homebrew/bin/brew shellenv fish | source
fish_add_path -gP ~/.local/bin
fish_add_path -gPa ~/.docker/bin "$HOME/Library/Application Support/Coursier/bin" /Applications/Obsidian.app/Contents/MacOS ~/.cargo/bin
test -f ~/.orbstack/shell/init2.fish; and source ~/.orbstack/shell/init2.fish 2>/dev/null
set -gx PI_AGY_PATH ~/.local/bin/agy-omp

status is-interactive; or return

set -g fish_greeting
set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx BAT_THEME ansi
set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
set -gx MANROFFOPT -c
set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
set -gx FZF_ALT_C_COMMAND 'fd --type d --hidden --follow --exclude .git'
set -gx FZF_CTRL_T_OPTS "--preview 'bat -n --color=always --line-range :200 {}'"
set -gx FZF_ALT_C_OPTS "--preview 'eza --tree --level=2 --color=always {}'"
set -gx FZF_DEFAULT_OPTS --color=16

zoxide init fish --cmd cd | source
fzf --fish | source
direnv hook fish | source

alias ls eza
alias ll 'eza -lah --git'
alias la 'eza -a'
alias lt 'eza --tree --level=2'
alias cat 'bat -pp'
alias vim nvim
alias lg lazygit
alias dots 'git --git-dir=$HOME/.dotfiles --work-tree=$HOME'
alias ompr 'omp --resume'

function _ls_after_cd --on-variable PWD
    eza
end

# Machine-specific additions (untracked). Last, so it can override anything above.
test -r ~/.config/fish/local.fish; and source ~/.config/fish/local.fish
