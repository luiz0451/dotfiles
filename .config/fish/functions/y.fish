function y --description 'Yazi, then cd to where it quit'
    set -l tmp (mktemp -t yazi-cwd.XXXXXX)
    yazi $argv --cwd-file=$tmp
    set -l cwd (command cat $tmp)
    test -n "$cwd" -a "$cwd" != "$PWD"; and cd -- $cwd
    rm -f -- $tmp
end
