#!/usr/bin/env bash

center_output() {
  local lines=()
  local max_width=0

  while IFS= read -r line; do
    lines+=("$line")
    local stripped
    stripped=$(printf '%s' "$line" | sed $'s/\033\[[0-9;]*m//g')
    local width=${#stripped}
    ((width > max_width)) && max_width=$width
  done < <(slide_content)

  local num_lines=${#lines[@]}
  local term_cols term_lines
  term_cols=$(tput cols 2>/dev/null || echo 80)
  term_lines=$(tput lines 2>/dev/null || echo 24)

  local pad_top=$(((term_lines - num_lines) / 2))
  local pad_left=$(((term_cols - max_width) / 2))
  ((pad_top < 0)) && pad_top=0
  ((pad_left < 0)) && pad_left=0

  local hpad=""
  ((pad_left > 0)) && hpad=$(printf '%*s' "$pad_left" '')

  clear

  local i
  for ((i = 0; i < pad_top; i++)); do
    printf '\n'
  done

  for line in "${lines[@]}"; do
    printf '%s%s\n' "$hpad" "$line"
  done
}
