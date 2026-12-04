# -*- mode: sh -*-
# shellcheck shell=bash disable=SC1090
#
# Common environment setup

# Default to LA timezone
export TZ="America/Los_Angeles"

# If running in a devcontainer, set the default editor to code with fallback to vim
if [ -f /usr/local/etc/vscode-dev-containers/meta.env ] || [ -f /usr/local/etc/dev-containers/meta.env ]; then
    EDITOR="$(command -v code 2>/dev/null || command -v vi)"
else
    # Fallback to vi(m)
    EDITOR="$(command -v vi)"
fi
export EDITOR="${EDITOR}"
export VISUAL="${EDITOR}"

# If this is Linux, set some properties
if [ "$(uname)" = "Linux" ]; then
    # When using libvirt, default to qemu for system
    export LIBVIRT_DEFAULT_URI=qemu:///system

    # Make Qt use GTK theme
    export QT_QPA_PLATFORMTHEME=qgnomeplatform
fi

# Set a default prompt in case it is not overridden anywhere else
# '<fg green>user@host<reset>:<fg red>pwd<reset>(#|$) '
PS1='\[\033[0;32m\]\u@\h\[\033[0m\]:\[\033[0;31m\]\w\[\033[00m\]\$ '

# Source my aliases file
[ -f ~/.aliases ] && . ~/.aliases
