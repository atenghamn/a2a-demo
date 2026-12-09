#!/usr/bin/env bash
# Slide: Real-world Use Cases
source "$(dirname "$0")/center.sh"

C="\033[0;96m" # Cyan
B="\033[0;94m" # Blue
W="\033[0;97m" # White
D="\033[0;90m" # Dark
G="\033[0;92m" # Green
Y="\033[0;93m" # Yellow
M="\033[0;95m" # Magenta
R="\033[0m"    # Reset

slide_content() {
  echo ""
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo -e "  ${W}█ █ █▀▀ █▀▀   █▀▀ █▀█ █▀▀ █▀▀ █▀▀${R}"
  echo -e "  ${W}█ █ ▀▀█ █▀    █   █▀█ ▀▀█ █▀  ▀▀█${R}"
  echo -e "  ${W}▀▀▀ ▀▀▀ ▀▀▀   ▀▀▀ ▀ ▀ ▀▀▀ ▀▀▀ ▀▀▀${R}"
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo ""
  echo -e "  ${G}●${R} ${W}Customer service${R}"
  echo -e "    ${D}Billing agent → Shipping agent → Returns agent${R}"
  echo -e "    ${D}Each specialized, each discoverable, hand off via A2A${R}"
  echo ""
  echo -e "  ${G}●${R} ${W}Enterprise workflows${R}"
  echo -e "    ${D}Approval chains across departments — each team owns their agent${R}"
  echo ""
  echo -e "  ${G}●${R} ${W}Dev tooling pipelines${R}"
  echo -e "    ${D}Code review agent → Test runner agent → Deploy agent${R}"
  echo ""
  echo -e "  ${Y}┌──────────────────────────────────────────────────────────────────────┐${R}"
  echo -e "  ${Y}│${R}  ${M}Key insight:${R}  each agent is owned by a ${W}different team${R},              ${Y}│${R}"
  echo -e "  ${Y}│${R}  written in a ${W}different language${R}, deployed ${W}independently${R}.            ${Y}│${R}"
  echo -e "  ${Y}│${R}  A2A is the ${C}contract${R} that lets them collaborate.                     ${Y}│${R}"
  echo -e "  ${Y}└──────────────────────────────────────────────────────────────────────┘${R}"
  echo ""
}

center_output
