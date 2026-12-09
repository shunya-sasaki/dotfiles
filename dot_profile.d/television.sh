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
    esac
  fi
  command tv "$@"
}
