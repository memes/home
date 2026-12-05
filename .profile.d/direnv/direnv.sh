#-*- mode: sh -*-
# shellcheck shell=bash
#
# Load direnv support

if command -v direnv >/dev/null 2>/dev/null; then
    eval "$(direnv hook bash)"
fi
