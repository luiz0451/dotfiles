function ssh --description 'Tint the background during an SSH session'
    isatty stdout; and printf '\e]11;#1a1a1a\a'
    command ssh $argv
    set -l ret $status
    isatty stdout; and printf '\e]111\a'
    return $ret
end
