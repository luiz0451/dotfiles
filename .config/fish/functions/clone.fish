function clone --description 'clone <url> [group] into ~/git/<group> and cd in'
    if not set -q argv[1]
        echo 'usage: clone <url> [group]' >&2
        return 2
    end
    set -l url (git ls-remote --get-url $argv[1])
    set -l group $argv[2]
    if test -z "$group"
        switch $url
            case '*forgejo*'
                set group forgejo
            case '*github.com*'
                set group github
            case '*codeberg.org*'
                set group codeberg
            case '*'
                echo "clone: unknown host in $url; pass the group: clone <url> <group>" >&2
                return 2
        end
    end
    set -l repo (path basename $url | string replace -r '\.git$' '')
    mkdir -p ~/git/$group; and git -C ~/git/$group clone $url; and cd ~/git/$group/$repo
end
