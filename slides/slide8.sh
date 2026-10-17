#!/usr/bin/env bash
# Slide 8: Takeaways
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
  echo -e "  ${W}▀█▀ █▀█ █ █ █▀▀ █▀█ █   █ █▀█ █ █ █▀▀${R}"
  echo -e "  ${W} █  █▀█ █▀▄ █▀  █▀█ █ █ █ █▀█  █▀ ▀▀█${R}"
  echo -e "  ${W} ▀  ▀ ▀ ▀ ▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀ ▀ ▀  ▀  ▀▀▀${R}"
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo ""
  echo -e "  ${G}●${R} A2A is an ${W}open protocol${R} for agent interoperability ─ not SDK lock-in${R}"
  echo -e "  ${G}●${R} Built on ${W}boring, proven standards${R}: HTTP + JSON-RPC 2.0"
  echo -e "  ${G}●${R} Simple enough to implement from scratch in an afternoon"
  echo -e "    (except for Rust, it takes many afternoons...)${R}"
  echo ""
  echo -e "  ${D}┌──────────────────────────────────────────────────────────────────┐${R}"
  echo -e "  ${D}│${R}  ${M}MCP${R}  ${D}=${R}  giving agents access to ${W}tools and data${R}                  ${D}│${R}"
  echo -e "  ${D}│${R}  ${C}A2A${R}  ${D}=${R}  agents ${W}collaborating with each other${R}                    ${D}│${R}"
  echo -e "  ${D}└──────────────────────────────────────────────────────────────────┘${R}"
  echo ""
  echo -e "  ${Y}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${R}"
  echo ""
  echo -e "  ${W}Try it yourself:${R}"
  echo ""
  echo -e "  ${G}▸${R} Spec:  ${C}https://google.github.io/A2A/${R}"
  echo -e "  ${G}▸${R} Run:   ${G}\$${R} docker compose up && ./demo.sh"
  echo -e "  ${G}▸${R} Implement your own agent ─ it's simpler than you think${R}"
  echo -e "  ${G}▸${R} Connect AI agents with A2A${R}"
  echo ""
  echo -e "  ${M}All code is in the repo ─ clone it, run it, break it, learn.${R}"
  echo -e "  ${M}https://github.com/atenghamn/a2a-demo${R}"
  echo ""
}

center_output
