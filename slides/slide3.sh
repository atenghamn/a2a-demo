#!/usr/bin/env bash
# Slide 3: What is A2A?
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
  echo -e "  ${W}█   █ █ █ █▀█ ▀█▀   █ █▀▀   █▀█ ▀▀█ █▀█${R}"
  echo -e "  ${W}█ █ █ █▀█ █▀█  █    █ ▀▀█   █▀█  ▄▀ █▀█${R}"
  echo -e "  ${W}▀ ▀ ▀ ▀ ▀ ▀ ▀  ▀    ▀ ▀▀▀   ▀ ▀ ▀▀▀ ▀ ▀${R}"
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo ""
  echo -e "  ${W}Three layers:${R}"
  echo ""
  echo -e "  ${Y}┌─────────────────────────────────────────────────────────────────────┐${R}"
  echo -e "  ${Y}│${R}  ${G}1.${R} ${W}Data Model${R}    ${D}─────${R}  Messages, Parts, Tasks, Agent Cards        ${Y}│${R}"
  echo -e "  ${Y}├─────────────────────────────────────────────────────────────────────┤${R}"
  echo -e "  ${Y}│${R}  ${G}2.${R} ${W}Operations${R}   ${D}─────${R}  ${C}message/send${R} as the primary method          ${Y}│${R}"
  echo -e "  ${Y}├─────────────────────────────────────────────────────────────────────┤${R}"
  echo -e "  ${Y}│${R}  ${G}3.${R} ${W}Transport${R}    ${D}─────${R}  JSON-RPC 2.0 over HTTP                      ${Y}│${R}"
  echo -e "  ${Y}└─────────────────────────────────────────────────────────────────────┘${R}"
  echo ""
  echo ""
  echo -e "  ${D}┌───────────────────────────────────────────────────────────────────┐${R}"
  echo -e "  ${D}│${R}  ${M}MCP${R}  ${D}=${R}  Tools for agents ${D}(give agents access to tools and data)${R}     ${D}│${R}"
  echo -e "  ${D}│${R}  ${C}A2A${R}  ${D}=${R}  Agents talking to agents ${D}(inter-agent communication)${R}        ${D}│${R}"
  echo -e "  ${D}└───────────────────────────────────────────────────────────────────┘${R}"
  echo ""
}

center_output
