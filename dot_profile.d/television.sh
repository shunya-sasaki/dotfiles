tv() {
  if [ -t 1 ] && [ "$#" -eq 1 ]; then
    case "$1" in
      dirs|dirs-root)
        local dir
        dir="$(command tv "$1")" || return
        if [ -n "$dir" ]; then
          cd -- "$dir"
        fi
        return
        ;;
      files)
        local selected file editor
        local -a targets
        targets=()
        selected="$(command tv "$1")" || return
        while IFS= read -r file; do
          [ -n "$file" ] && targets+=("$file")
        done <<< "$selected"
        if [ "${#targets[@]}" -gt 0 ]; then
          editor="${VISUAL:-${EDITOR:-nvim}}"
          "$editor" -- "${targets[@]}"
        fi
        return
        ;;
    esac
  fi
  command tv "$@"
}

shell=${SHELL##*/}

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

