#-*- mode: sh; eval: (sh-set-shell "zsh") -*-
# shellcheck shell=sh
#
# Load direnv support

if command -v direnv >/dev/null 2>/dev/null; then
    eval "$(direnv hook zsh)"
fi
