autoload -Uz add-zle-hook-widget

if [[ ! -o interactive ]]; then
  return
fi

_cursor_overwrite_indicator_bar() {
  printf '\e[6 q' > /dev/tty
}

_cursor_overwrite_indicator_block() {
  printf '\e[2 q' > /dev/tty
}

_cursor_overwrite_indicator_update() {
  if [[ $ZLE_STATE == *overwrite* ]]; then
    _cursor_overwrite_indicator_block
  else
    _cursor_overwrite_indicator_bar
  fi
}

_cursor_overwrite_indicator_finish() {
  printf '\e[0 q' > /dev/tty
}

_cursor_overwrite_indicator_add_hook() {
  add-zle-hook-widget -d "$1" "$2" 2>/dev/null
  add-zle-hook-widget "$1" "$2"
}

_cursor_overwrite_indicator_add_hook line-init _cursor_overwrite_indicator_update
_cursor_overwrite_indicator_add_hook line-pre-redraw _cursor_overwrite_indicator_update
_cursor_overwrite_indicator_add_hook line-finish _cursor_overwrite_indicator_finish
