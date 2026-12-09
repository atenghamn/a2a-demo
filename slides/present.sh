#!/usr/bin/env bash
# present.sh - Space/Enter = next, b = back, q = quit.

DIR="$(dirname "$0")"
SLIDES=("$DIR"/slide{1,2,3,4,5,10,11,12,13,6,14,15,16,7,8,9}.sh)
TOTAL=${#SLIDES[@]}
CURRENT=0

show_slide() {
  bash "${SLIDES[$CURRENT]}"
}

show_slide

while true; do
  read -rsn1 key
  case "$key" in
  '' | ' ') # Enter or Space = next
    if ((CURRENT < TOTAL - 1)); then
      ((CURRENT++))
      show_slide
    fi
    ;;
  b | B) # Back
    if ((CURRENT > 0)); then
      ((CURRENT--))
      show_slide
    fi
    ;;
  q | Q) # Quit
    clear
    exit 0
    ;;
  esac
done
