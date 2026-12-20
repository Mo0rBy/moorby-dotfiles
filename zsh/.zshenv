export XDG_CONFIG_HOME="$HOME/.config"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"

[[ -r "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

if [[ -r "$ZDOTDIR/.zshenv.local" ]]; then
    source "$ZDOTDIR/.zshenv.local"
fi
