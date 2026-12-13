function fish_prompt --description 'robbyrussell: ➜  folder git:(branch) ✗'
    set -l last $status
    set -l arrow (set_color -o green)
    test $last -ne 0; and set arrow (set_color -o red)

    set -l repo
    if git rev-parse --git-dir >/dev/null 2>&1
        set -l branch (git symbolic-ref --quiet --short HEAD; or git rev-parse --short HEAD 2>/dev/null)
        set repo (set_color -o blue)' git:('(set_color red)$branch(set_color blue)')'
        set -l changes (git status --porcelain 2>/dev/null)
        set -q changes[1]; and set repo "$repo"(set_color yellow)' ✗'
    end

    echo -ns $arrow '➜  ' (set_color cyan) (prompt_pwd | path basename) $repo (set_color normal) ' '
end
