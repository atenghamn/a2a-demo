#!/usr/bin/env bash
# Slide 6: What does it solve?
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
  echo -e "  ${W}█   █ █ █ █▀█ ▀█▀   █▀▄ █▀█ █▀▀ █▀▀   █ ▀█▀   █▀▀ █▀█ █   █ █ █▀▀${R}"
  echo -e "  ${W}█ █ █ █▀█ █▀█  █    █ █ █ █ █▀  ▀▀█   █  █    ▀▀█ █ █ █   ▀▀█ █▀ ${R}"
  echo -e "  ${W}▀ ▀ ▀ ▀ ▀ ▀ ▀  ▀    ▀▀  ▀▀▀ ▀▀▀ ▀▀▀   ▀  ▀    ▀▀▀ ▀▀▀ ▀▀▀  ▀  ▀▀▀${R}"
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo ""
  echo ""
  echo -e "  ${W}The \"agent-to-agent\" part becomes meaningful when you compose them:${R}"
  echo ""
  echo ""
  echo -e "  ${Y}                    ┌─────────────────┐${R}"
  echo -e "  ${Y}                    │${R}  ${W}Coordinator${R}    ${Y}│${R}"
  echo -e "  ${Y}                    │${R}  ${D}Agent${R}          ${Y}│${R}"
  echo -e "  ${Y}                    └──┬──────┬──────┬┘${R}"
  echo -e "  ${D}           discovers   │      │      │   routes work${R}"
  echo -e "  ${D}           via cards   │      │      │   by skills${R}"
  echo -e "  ${Y}              ┌────────┘      │      └────────┐${R}"
  echo -e "  ${Y}              ▼               ▼               ▼${R}"
  echo -e "  ${G}     ┌─────────────┐  ┌─────────────┐  ┌─────────────┐${R}"
  echo -e "  ${G}     │${R} ${C}Agent A${R}     ${G}│  │${R} ${C}Agent B${R}     ${G}│  │${R} ${C}Agent C${R}     ${G}│${R}"
  echo -e "  ${G}     │${R} ${D}skill: echo${R} ${G}│  │${R} ${D}skill: calc${R} ${G}│  │${R} ${D}skill: task${R} ${G}│${R}"
  echo -e "  ${G}     └─────────────┘  └─────────────┘  └─────────────┘${R}"
  echo ""
  echo ""
  echo -e "  ${G}●${R} ${W}Discovery${R}    ${D}─${R} find agents via Agent Cards"
  echo -e "  ${G}●${R} ${W}Messaging${R}    ${D}─${R} communicate via message/send"
  echo -e "  ${G}●${R} ${W}Lifecycle${R}    ${D}─${R} track tasks through state transitions"
  echo -e "  ${G}●${R} ${W}Composition${R}  ${D}─${R} orchestrate multi-step workflows across agents"
  echo ""
}

center_output
