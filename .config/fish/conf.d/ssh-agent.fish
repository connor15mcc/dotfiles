switch (uname)
  case Linux
    # Bitwarden SSH agent (via Flatpak)
    set -gx SSH_AUTH_SOCK "$HOME/.var/app/com.bitwarden.desktop/data/.bitwarden-ssh-agent.sock"
    # HACK:
    #   You'll also need to specify this in environment.d, but that doesn't
    #   support env var expansion.. so we'll do it for you :/
    set -l env_file "$HOME/.config/environment.d/10-ssh-agent.conf"
    set -l env_value "SSH_AUTH_SOCK=$SSH_AUTH_SOCK"

    if not test -f "$env_file"; or test (cat "$env_file") != "$env_value"
        mkdir -p (dirname "$env_file")
        echo "$env_value" > "$env_file"
    end
  case Darwin
    # macOS SSH agent
    if not pgrep ssh-agent | string collect >/dev/null
        eval (ssh-agent -c)
        set -Ux SSH_AGENT_PID $SSH_AGENT_PID
        set -Ux SSH_AUTH_SOCK $SSH_AUTH_SOCK
    end
  end
