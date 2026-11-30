function __pick_fzf
    fzf --ansi \
        --height 17 \
        --prompt '>' \
        --tiebreak index \
        --preview-window 'right:50%:noborder' \
        --bind 'start,resize:transform:test $FZF_COLUMNS -lt 80 && echo hide-preview || echo show-preview' \
        --bind 'ctrl-/:toggle-preview' \
        $argv
end
