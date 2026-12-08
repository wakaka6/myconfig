# === 
# === aliases
# === 
alias nv=nvim
alias ls=lsd
alias sudo="sudo "
alias lg="lazygit"
alias ipy="ipython3"
alias pweb="python -m http.server 8000"
# alias tldr="tldr -t ocean"
alias pxy="proxychains -q"
alias transc="proxychains -q trans -t en -shell"
alias transe="proxychains -q trans -t zh -shell"
alias transl="proxychains -q trans -t en+zh -shell"

_amethyst_floating_script="$HOME/myconfig/amethyst/scripts/floating.rb"
if [[ ! -x "$_amethyst_floating_script" ]]; then
    _amethyst_floating_script="${${(%):-%N}:A:h}/../amethyst/scripts/floating.rb"
fi

amfloat() {
    "$_amethyst_floating_script" "$@"
}

# NOTE: no `kitten ssh` alias — it would set TERM=xterm-kitty on hop1, which
# nested ssh then inherits and breaks hop2. ~/.ssh/config SetEnv TERM handles it.
