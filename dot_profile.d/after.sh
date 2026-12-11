shell=${SHELL##*/}
# starship
if command -v starship &> /dev/null; then
    eval "$(starship init $shell)"
fi
# television
if command -v tv &> /dev/null; then
    eval "$(tv init $shell)"
    # zsh: run `cd`/`pushd` right after selecting a directory with Ctrl-T
    if [ -n "$ZSH_VERSION" ]; then
        _tv_smart_autocomplete_accept() {
            local before=$BUFFER
            _tv_smart_autocomplete
            local -a words=(${(z)BUFFER})
            if [[ $BUFFER != "$before" ]] && { [[ ${words[1]} == cd ]] || [[ ${words[1]} == pushd ]]; }; then
                zle accept-line
            fi
        }
        zle -N tv-smart-autocomplete _tv_smart_autocomplete_accept
    fi
fi
# zoxide
if command -v zoxide &> /dev/null; then
    eval "$(zoxide init $shell)"
fi
# direnv
if command -v direnv &> /dev/null; then
    eval "$(direnv hook $shell)"
fi
# mise
if command -v mise &> /dev/null; then
    eval "$(mise activate $shell)"
fi
