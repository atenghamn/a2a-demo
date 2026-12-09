#!/usr/bin/env bash
# Slide: Multi-turn Conversations
source "$(dirname "$0")/center.sh"

C="\033[0;96m"   # Cyan
B="\033[0;94m"   # Blue
W="\033[0;97m"   # White
D="\033[0;90m"   # Dark
G="\033[0;92m"   # Green
Y="\033[0;93m"   # Yellow
RED="\033[0;91m" # Red
R="\033[0m"      # Reset

slide_content() {
  echo ""
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo -e "  ${W}█▀▄ █▀█ █▀▀ █ █   █▀█ █▀█ █▀▄   █▀▀ █▀█ █▀█ ▀█▀ █ █${R}"
  echo -e "  ${W}█▀▄ █▀█ █   █▀▄   █▀█ █ █ █ █   █▀  █ █ █▀▀  █  █▀█${R}"
  echo -e "  ${W}▀▀  ▀ ▀ ▀▀▀ ▀ ▀   ▀ ▀ ▀ ▀ ▀▀    ▀   ▀▀▀ ▀ ▀  ▀  ▀ ▀${R}"
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo ""
  echo -e "  ${G}●${R} Agent can set state to ${RED}input-required${R} to ask for clarification"
  echo -e "  ${G}●${R} Client responds with the ${W}same task ID${R} to continue"
  echo -e "  ${G}●${R} Enables ${W}real dialog${R}, not just one-shot request → response"
  echo ""
  echo -e "  ${Y}┌──────────────────────────────────────────────────────────────────────┐${R}"
  echo -e "  ${Y}│${R}  ${W}Client${R}                               ${W}Agent${R}                          ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}│${R}  ${D}── \"book me a flight\" ────▶${R}     ${C}│${R}                              ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}│${R}  ${D}◀──── \"what dates?\" ───────${R}     ${C}│${R}  ${RED}input-required${R}              ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}│${R}  ${D}── \"Dec 20 to Dec 27\" ────▶${R}     ${C}│${R}                              ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}│${R}  ${D}◀──── \"booked! seat 12A\" ──${R}     ${C}│${R}  ${G}completed${R}                   ${Y}│${R}"
  echo -e "  ${Y}└──────────────────────────────────────────────────────────────────────┘${R}"
  echo ""
}

center_output
