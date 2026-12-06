function prompt_container
    if test -r /run/.containerenv
        set -l name (string match -r '^name="([^"]+)"' </run/.containerenv)[2]
        if test -n "$name"
            echo -n "$name"
            return
        end
    end

    if set -q container
        echo -n toolbx
    end
end
