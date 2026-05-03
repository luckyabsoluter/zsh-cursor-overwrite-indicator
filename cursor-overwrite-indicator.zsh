# ~/.zsh/cursor-overwrite-indicator.zsh

autoload -Uz add-zle-hook-widget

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

_cursor_overwrite_indicator_toggle_overwrite() {
  zle .overwrite-mode
  _cursor_overwrite_indicator_update
}

_cursor_overwrite_indicator_finish() {
  printf '\e[0 q' > /dev/tty
}

zle -N _cursor_overwrite_indicator_toggle_overwrite

add-zle-hook-widget line-init _cursor_overwrite_indicator_update
add-zle-hook-widget line-pre-redraw _cursor_overwrite_indicator_update
add-zle-hook-widget line-finish _cursor_overwrite_indicator_finish

bindkey '^O' _cursor_overwrite_indicator_toggle_overwrite
