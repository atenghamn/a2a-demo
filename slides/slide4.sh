#!/usr/bin/env bash
# Slide 4: Agent Discovery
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
  echo -e "  ${W}█▀█ █▀▀ █▀▀ █▀█ ▀█▀   █▀▄ █ █▀▀ █▀▀ █▀█ █ █ █▀▀ █▀█ █ █${R}"
  echo -e "  ${W}█▀█ █ █ █▀  █ █  █    █ █ █ ▀▀█ █   █ █ ▀▀█ █▀  █▀▀  █▀${R}"
  echo -e "  ${W}▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀  ▀    ▀▀  ▀ ▀▀▀ ▀▀▀ ▀▀▀  ▀  ▀▀▀ ▀ ▀  ▀ ${R}"
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo ""
  echo -e "  ${G}●${R} Every A2A agent exposes ${C}/.well-known/agent-card.json${R}"
  echo -e "  ${G}●${R} Clients fetch the card first, then decide whether to interact"
  echo -e "  ${G}●${R} Similar to ${C}/.well-known/openid-configuration${R} or ${C}robots.txt${R}"
  echo ""
  echo -e "  ${D}Example card:${R}"
  echo -e "  ${Y}┌──────────────────────────────────────────────────────────────────────┐${R}"
  echo -e "  ${Y}│${R}  ${D}{${R}                                                                   ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}\"name\"${R}: ${G}\"Calculator Agent\"${R},                                       ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}\"description\"${R}: ${G}\"Performs arithmetic operations\"${R},                  ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}\"version\"${R}: ${G}\"1.0.0\"${R},                                               ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}\"url\"${R}: ${G}\"http://localhost:5001\"${R},                                   ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}\"skills\"${R}: [{ ${C}\"id\"${R}: ${G}\"calculator\"${R}, ${C}\"name\"${R}: ${G}\"Calculator\"${R} }],         ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}\"capabilities\"${R}: { ${C}\"streaming\"${R}: ${W}false${R}, ${C}\"pushNotifications\"${R}: ${W}false${R} }${Y}│${R}"
  echo -e "  ${Y}│${R}  ${D}}${R}                                                                   ${Y}│${R}"
  echo -e "  ${Y}└──────────────────────────────────────────────────────────────────────┘${R}"
  echo ""
}

center_output
