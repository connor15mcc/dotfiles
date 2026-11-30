function pick_jj_change
    if not jj --ignore-working-copy root >/dev/null 2>&1
        commandline --function repaint
        return
    end

    set -l template 'label("change_id", change_id.shortest(8)) ++ " " ++ if(description, description.first_line(), label("description placeholder", "(no description)")) ++ "\n"'
    set -l change (jj --ignore-working-copy log --no-graph --color always --template $template \
        | __pick_fzf --preview 'jj --ignore-working-copy show --color always {1}' \
        | string split --fields 1 ' ')

    if test -n "$change"
        commandline --insert $change
    end
    commandline --function repaint
end
