# Graphical Ghostty launches do not inherit ZDOTDIR from .zprofile or .xprofile.
if [[ -n ${GHOSTTY_RESOURCES_DIR:-} ]]; then
    export ZDOTDIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"
fi
