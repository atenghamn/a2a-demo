#!/usr/bin/env bash
# Slide: Beyond Text — File and Data Parts
source "$(dirname "$0")/center.sh"

C="\033[0;96m" # Cyan
B="\033[0;94m" # Blue
W="\033[0;97m" # White
D="\033[0;90m" # Dark
G="\033[0;92m" # Green
Y="\033[0;93m" # Yellow
R="\033[0m"    # Reset

slide_content() {
  echo ""
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo -e "  ${W}█▀▄ █▀▀ █ █ █▀█ █▀█ █▀▄   ▀█▀ █▀▀ █ █ ▀█▀${R}"
  echo -e "  ${W}█▀▄ █▀   █▀ █ █ █ █ █ █    █  █▀  ▀▄▀  █ ${R}"
  echo -e "  ${W}▀▀  ▀▀▀  ▀  ▀▀▀ ▀ ▀ ▀▀     ▀  ▀▀▀ ▀ ▀  ▀ ${R}"
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo ""
  echo -e "  ${G}●${R} Parts aren't just text — a ${W}Part${R} can carry different content:"
  echo -e "    ${D}─${R} ${C}text${R}  ${D}(string)${R}    ${C}raw${R}  ${D}(bytes/base64)${R}    ${C}url${R}  ${D}(URI ref)${R}    ${C}data${R}  ${D}(JSON)${R}"
  echo -e "  ${G}●${R} Plus metadata: ${C}media_type${R}, ${C}filename${R}"
  echo -e "  ${G}●${R} Agents declare what they accept via ${W}input/output modes${R}"
  echo ""
  echo -e "  ${D}Binary file as a Part:${R}"
  echo -e "  ${Y}┌──────────────────────────────────────────────────────────────────────┐${R}"
  echo -e "  ${Y}│${R}  ${W}{${R}                                                                   ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}\"raw\"${R}: ${G}\"JVBERi0xLjQg...\"${R},          ${D}← base64 encoded${R}               ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}\"filename\"${R}: ${G}\"report.pdf\"${R},                                         ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}\"media_type\"${R}: ${G}\"application/pdf\"${R}                                   ${Y}│${R}"
  echo -e "  ${Y}│${R}  ${W}}${R}                                                                   ${Y}│${R}"
  echo -e "  ${Y}└──────────────────────────────────────────────────────────────────────┘${R}"
  echo ""
}

center_output
