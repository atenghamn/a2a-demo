#!/usr/bin/env bash
# Slide 2: The A2A Protocol
source "$(dirname "$0")/center.sh"

B="\033[0;94m"  # Blue
W="\033[0;97m"  # White
D="\033[0;90m"  # Dark
G="\033[0;92m"  # Green
C="\033[0;96m"  # Cyan
R="\033[0m"     # Reset

slide_content() {
echo ""
echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
echo -e "  ${W}█▀█ ▀▀█ █▀█   █▀█ █▀█ █▀█ ▀█▀ █▀█ █▀▀ █▀█ █  ${R}"
echo -e "  ${W}█▀█  ▄▀ █▀█   █▀▀ █▀▀ █ █  █  █ █ █   █ █ █  ${R}"
echo -e "  ${W}▀ ▀ ▀▀▀ ▀ ▀   ▀   ▀ ▀ ▀▀▀  ▀  ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀${R}"
echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
echo ""
echo -e "  ${G}●${R} What is an agent? Not all agents are AI agents."
echo -e "  ${G}●${R} AI agents are everywhere, but they ${W}don't talk to each other${R}"
echo -e "  ${G}●${R} What if agents could ${W}discover${R} each other and ${W}communicate${R}"
echo -e "    across languages and frameworks, the same way web services"
echo -e "    do with REST?"
echo -e "  ${G}●${R} Google published the ${C}A2A protocol${R} spec to solve exactly this"
echo ""
}

center_output
