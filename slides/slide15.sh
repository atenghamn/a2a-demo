#!/usr/bin/env bash
# Slide: Security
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
  echo -e "  ${W}█▀▀ █▀▀ █▀▀ █ █ █▀█ █ ▀█▀ █ █${R}"
  echo -e "  ${W}▀▀█ █▀  █   █ █ █▀▀ █  █   █▀${R}"
  echo -e "  ${W}▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀  ▀   ▀ ${R}"
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo ""
  echo -e "  ${G}●${R} Agent Cards declare ${W}supported auth${R} — OpenAPI-style security schemes"
  echo -e "  ${G}●${R} Supports ${C}API keys${R}, ${C}HTTP auth (bearer)${R}, ${C}OAuth 2.0${R}, ${C}mutual TLS${R}"
  echo -e "  ${G}●${R} Input/output mode negotiation prevents agents from leaking data"
  echo ""
  echo -e "  ${D}Security in the agent card:${R}"
  echo -e "  ${Y}┌──────────────────────────────────────────────────────────────────────┐${R}"
  echo -e "  ${Y}│${R}  ${C}\"securitySchemes\"${R}: {                                                ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}\"bearer\"${R}: { ${C}\"scheme\"${R}: ${G}\"bearer\"${R}, ${C}\"bearerFormat\"${R}: ${G}\"JWT\"${R} }           ${Y}│${R}"
  echo -e "  ${Y}│${R}  },                                                                  ${Y}│${R}"
  echo -e "  ${Y}│${R}  ${C}\"securityRequirements\"${R}: [{ ${C}\"schemes\"${R}: { ${C}\"bearer\"${R}: {} } }]           ${Y}│${R}"
  echo -e "  ${Y}└──────────────────────────────────────────────────────────────────────┘${R}"
  echo ""
}

center_output
