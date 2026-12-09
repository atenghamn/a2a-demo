#!/usr/bin/env bash
# Slide: Adoption & Ecosystem
source "$(dirname "$0")/center.sh"

C="\033[0;96m" # Cyan
B="\033[0;94m" # Blue
W="\033[0;97m" # White
D="\033[0;90m" # Dark
G="\033[0;92m" # Green
R="\033[0m"    # Reset

slide_content() {
  echo ""
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo -e "  ${W}█▀█ █▀▄ █▀█ █▀█ ▀█▀ █ █▀█ █▀█${R}"
  echo -e "  ${W}█▀█ █ █ █ █ █▀▀  █  █ █ █ █ █${R}"
  echo -e "  ${W}▀ ▀ ▀▀  ▀▀▀ ▀    ▀  ▀ ▀▀▀ ▀ ▀${R}"
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo ""
  echo -e "  ${G}●${R} Started at ${W}Google${R}, now at the ${W}Linux Foundation${R} — fully open"
  echo -e "  ${G}●${R} ${W}50+ companies${R} in the working group:"
  echo -e "    ${D}Salesforce, SAP, Atlassian, LangChain, Cohere...${R}"
  echo -e "  ${G}●${R} Official SDKs: ${C}Python${R}, ${C}JS${R}, ${C}Java${R}, ${C}.NET${R}, ${C}Go${R}, ${C}Rust${R}"
  echo -e "  ${G}●${R} The protocol is simple enough that ${W}adoption is real${R}"
  echo ""
  echo ""
}

center_output
