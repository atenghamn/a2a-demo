#!/usr/bin/env bash
# Slide 5: The Message Exchange
source "$(dirname "$0")/center.sh"

C="\033[0;96m"   # Cyan
B="\033[0;94m"   # Blue
W="\033[0;97m"   # White
D="\033[0;90m"   # Dark
G="\033[0;92m"   # Green
Y="\033[0;93m"   # Yellow
M="\033[0;95m"   # Magenta
RED="\033[0;91m" # Red
R="\033[0m"      # Reset

slide_content() {
  echo ""
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo -e "  ${W}▀█▀ █ █ █▀▀   █▄ ▄█ █▀▀ █▀▀ █▀▀ █▀█ █▀▀ █▀▀   █▀▀ █ █ █▀▀ █ █${R}"
  echo -e "  ${W} █  █▀█ █▀    █ █ █ █▀  ▀▀█ ▀▀█ █▀█ █ █ █▀    █▀  ▀▄▀ █   █▀█${R}"
  echo -e "  ${W} ▀  ▀ ▀ ▀▀▀   ▀   ▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀   ▀▀▀ ▀ ▀ ▀▀▀ ▀ ▀${R}"
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo ""
  echo -e "  ${G}●${R} Communication uses ${W}JSON-RPC 2.0${R} ─ a well-known, simple standard${R}"
  echo -e "  ${G}●${R} Client sends ${C}message/send${R} with a Message (role + parts)${R}"
  echo -e "  ${G}●${R} Agent responds with a Task: ${W}id${R}, ${W}status${R}, ${W}artifacts${R}, ${W}history${R}"
  echo -e "  ${G}●${R} Task states: ${Y}submitted${R} ${D}→${R} ${C}working${R} ${D}→${R} ${G}completed${R} (or${R} ${RED}failed${R}/${R}${RED}canceled${R})${R}"
  echo ""
  echo -e "  ${W}Request:${R}"
  echo -e "  ${Y}┌──────────────────────────────────────────────────────────────────────┐${R}"
  echo -e "  ${Y}│${R}  ${M}POST /${R}                                                              ${Y}│${R}"
  echo -e "  ${Y}│${R}  ${W}{${R} ${C}\"jsonrpc\"${R}:${G}\"2.0\"${R}, ${C}\"id\"${R}:${G}\"1\"${R}, ${C}\"method\"${R}:${G}\"message/send\"${R},               ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}\"params\"${R}:{ ${C}\"message\"${R}:{                                            ${Y}│${R}"
  echo -e "  ${Y}│${R}      ${C}\"role\"${R}:${G}\"user\"${R},                                                  ${Y}│${R}"
  echo -e "  ${Y}│${R}      ${C}\"parts\"${R}:[{${C}\"type\"${R}:${G}\"text\"${R},${C}\"text\"${R}:${G}\"add 3 5\"${R}${W}                        ${Y}│${R}"
  echo -e "  ${Y}│${R}    }}                                                                ${Y}│${R}"
  echo -e "  ${Y}└──────────────────────────────────────────────────────────────────────┘${R}"
  echo ""
  echo -e "  ${W}Response:${R}"
  echo -e "  ${Y}┌──────────────────────────────────────────────────────────────────────┐${R}"
  echo -e "  ${Y}│${R}  ${W}{${R} ${C}\"result\"${R}:{                                                        ${Y}│${R}"
  echo -e "  ${Y}│${R}      ${C}\"id\"${R}:${G}\"abc-123\"${R},                                                 ${Y}│${R}"
  echo -e "  ${Y}│${R}      ${C}\"status\"${R}:{ ${C}\"state\"${R}:${G}\"completed\"${R} },                               ${Y}│${R}"
  echo -e "  ${Y}│${R}      ${C}\"artifacts\"${R}:[{${C}\"parts\"${R}:[{${C}\"type\"${R}:${G}\"text\"${R},${C}\"text\"${R}:${G}\"Result: 8\"${R}}]}]    ${Y}│${R}"
  echo -e "  ${Y}│${R}  ${W}}${R}                                                                   ${Y}│${R}"
  echo -e "  ${Y}└──────────────────────────────────────────────────────────────────────┘${R}"
  echo ""
  echo -e "  ${G}●${R} Streaming supported via ${W}Server-Sent Events${R} for long-running tasks"
  echo ""
}

center_output
