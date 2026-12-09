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
