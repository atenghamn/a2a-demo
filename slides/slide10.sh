#!/usr/bin/env bash
# Slide: Streaming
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
  echo -e "  ${W}█▀▀ ▀█▀ █▀█ █▀▀ █▀█ █▄ ▄█ █ █▀█ █▀▀${R}"
  echo -e "  ${W}▀▀█  █  █▀▀ █▀  █▀█ █ █ █ █ █ █ █ █${R}"
  echo -e "  ${W}▀▀▀  ▀  ▀ ▀ ▀▀▀ ▀ ▀ ▀   ▀ ▀ ▀ ▀ ▀▀▀${R}"
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo ""
  echo -e "  ${G}●${R} Use ${C}SendStreamingMessage${R} instead of ${C}SendMessage${R} for long tasks"
  echo -e "  ${G}●${R} Agent responds via ${W}Server-Sent Events (SSE)${R} — real-time updates"
  echo -e "  ${G}●${R} Two event types:"
  echo -e "    ${D}─${R} ${C}TaskStatusUpdateEvent${R}    ${D}state changes (working → completed)${R}"
  echo -e "    ${D}─${R} ${C}TaskArtifactUpdateEvent${R}  ${D}partial results as they're produced${R}"
  echo ""
  echo -e "  ${Y}┌──────────────────────────────────────────────────────────────────────┐${R}"
  echo -e "  ${Y}│${R}  ${W}Client${R}                               ${W}Agent${R}                          ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}│${R}  ${D}── SendStreamingMessage ────▶${R}   ${C}│${R}                              ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}│${R}  ${D}◀── status = working ──────────${R} ${C}│${R}                              ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}│${R}  ${D}◀── artifact chunk 1 ──────────${R} ${C}│${R}                              ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}│${R}  ${D}◀── artifact chunk 2 ──────────${R} ${C}│${R}                              ${Y}│${R}"
  echo -e "  ${Y}│${R}    ${C}│${R}  ${D}◀── status = completed ────────${R} ${C}│${R}                              ${Y}│${R}"
  echo -e "  ${Y}└──────────────────────────────────────────────────────────────────────┘${R}"
  echo ""
}

center_output
