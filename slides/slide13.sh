#!/usr/bin/env bash
# Slide: Task Operations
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
  echo -e "  ${W}▀█▀ █▀█ █▀▀ █ █   █▀█ █▀█ █▀▀${R}"
  echo -e "  ${W} █  █▀█ ▀▀█ █▀▄   █ █ █▀▀ ▀▀█${R}"
  echo -e "  ${W} ▀  ▀ ▀ ▀▀▀ ▀ ▀   ▀▀▀ ▀   ▀▀▀${R}"
  echo -e "${B}  ══════════════════════════════════════════════════════════════════════════${R}"
  echo ""
  echo -e "  ${G}●${R} ${C}SendMessage${R} isn't the only method — there's more:"
  echo ""
  echo -e "  ${Y}┌──────────────────────────────────────────────────────────────────────┐${R}"
  echo -e "  ${Y}│${R}  ${C}GetTask${R}                          ${D}─${R}  Poll a task for current status  ${Y}│${R}"
  echo -e "  ${Y}├──────────────────────────────────────────────────────────────────────┤${R}"
  echo -e "  ${Y}│${R}  ${C}CancelTask${R}                       ${D}─${R}  Abort a running task            ${Y}│${R}"
  echo -e "  ${Y}├──────────────────────────────────────────────────────────────────────┤${R}"
  echo -e "  ${Y}│${R}  ${C}CreateTaskPushNotificationConfig${R}  ${D}─${R}  Register a webhook for updates ${Y}│${R}"
  echo -e "  ${Y}└──────────────────────────────────────────────────────────────────────┘${R}"
  echo ""
  echo -e "  ${G}●${R} ${W}GetTask${R} lets you fire-and-forget, then check back later"
  echo -e "  ${G}●${R} ${W}Push notifications${R} = agent calls ${C}your${R} webhook when state changes"
  echo ""
}

center_output
