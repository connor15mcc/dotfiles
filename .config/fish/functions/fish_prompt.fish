function fish_prompt --description 'Write out the prompt'
    set -l last_pipestatus $pipestatus
    set -lx __fish_last_status $status # Export for __fish_print_pipestatus.
    set -l normal (set_color normal)

    # Color the prompt differently when we're root
    set -l color_cwd $fish_color_cwd
    set -l suffix '$'
    if functions -q fish_is_root_user; and fish_is_root_user
        if set -q fish_color_cwd_root
            set color_cwd $fish_color_cwd_root
        end
        set suffix '#'
    end

    # use `prompt_login` iff SSH or a container, otherwise just the basic prompt
    set -l login_prompt ''
    if set -q container
        set login_prompt (id -un)'@'(prompt_container)' '
    else if set -q SSH_TTY
        set login_prompt (prompt_login)' '
    end

    # Write pipestatus
    # If the status was carried over (if no command is issued or if `set` leaves the status untouched), don't bold it.
    set -l bold_flag --bold
    set -q __fish_prompt_status_generation; or set -g __fish_prompt_status_generation $status_generation
    if test $__fish_prompt_status_generation = $status_generation
        set bold_flag
    end
    set __fish_prompt_status_generation $status_generation
    set -l status_color (set_color $fish_color_status)
    set -l statusb_color (set_color $bold_flag $fish_color_status)
    set -l prompt_status (__fish_print_pipestatus "[" "]" "|" "$status_color" "$statusb_color" $last_pipestatus)

    if contains -- --final-rendering $argv
      # transient prompt (no git info, oneline)
      echo -n -s $login_prompt (set_color $color_cwd) (prompt_pwd --full-length-dirs 2) $normal " " $suffix " "
    else
      echo -n -s $login_prompt (set_color $color_cwd) (prompt_pwd --full-length-dirs 2) $normal (fish_vcs_prompt) $normal " "$prompt_status \n $suffix " "
    end
end
