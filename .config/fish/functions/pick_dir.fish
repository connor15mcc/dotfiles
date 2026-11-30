function pick_dir
    set -l line (begin
            zoxide query --list --score
            fd --type d --max-depth 1 --absolute-path . $HOME/src | string trim --right --chars / | string replace -r -- '^' '- '
        end | awk '{
                score = $1
                path = $0
                sub(/^ *[^ ]+ /, "", path)
                if (!seen[path]++) printf "%7s  %s\n", score, path
            }' | __pick_fzf --scheme path)

    if test -n "$line"
        cd (string replace -r '^\s*\S+\s+' '' -- $line)
    end
    commandline --function repaint
end
