#!/usr/bin/env bash
# A2A Protocol Demo - Interactive walkthrough of use cases
#
# Prerequisites: Start all agents first (docker-compose up, or individually)
#
# This script walks through the key A2A use cases with live examples.

set -euo pipefail

PREFIX="${1:-http://localhost}"
BLUE='\033[0;34m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
NC='\033[0m'

header()  { echo -e "\n${BOLD}${BLUE}━━━ $* ━━━${NC}\n"; }
explain() { echo -e "${YELLOW}$*${NC}"; }
result()  { echo -e "${GREEN}$*${NC}"; }
pause()   { echo -e "\n${BOLD}Press Enter to continue...${NC}"; read -r; }

send_message() {
  local url="$1" text="$2"
  local msg_id="msg-$(date +%s%N)"
  curl -sf --connect-timeout 5 --max-time 15 -X POST "$url" \
    -H "Content-Type: application/json" \
    -d "{\"jsonrpc\":\"2.0\",\"id\":\"1\",\"method\":\"SendMessage\",\"params\":{\"message\":{\"role\":\"ROLE_USER\",\"messageId\":\"$msg_id\",\"parts\":[{\"type\":\"text\",\"text\":\"$text\"}]}}}"
}

# Extract text from any A2A response format (v0.3 flat task or v1.0 wrapped message/task)
extract_text() {
  python3 -c "
import json, sys
try:
    r = json.load(sys.stdin)
    result = r.get('result', {})
    parts = []
    if 'message' in result:
        parts = result['message'].get('parts', [])
    elif 'task' in result:
        for a in result['task'].get('artifacts', []):
            parts.extend(a.get('parts', []))
    elif 'artifacts' in result:
        for a in result['artifacts']:
            parts.extend(a.get('parts', []))
    texts = [p['text'] for p in parts if 'text' in p]
    if texts:
        print(texts[0])
    elif 'error' in r:
        print('(error: ' + r['error'].get('message','unknown') + ')')
    else:
        print('(no text in response)')
except Exception as e:
    print('(no response)')
"
}

echo -e "${BOLD}"
echo "╔══════════════════════════════════════════════╗"
echo "║         A2A Protocol Demo Walkthrough        ║"
echo "║                                              ║"
echo "║  Use Cases for Agent-to-Agent Communication  ║"
echo "╚══════════════════════════════════════════════╝"
echo -e "${NC}"

# ─────────────────────────────────────────────────────────────────
header "USE CASE 1: Agent Discovery"
explain "Before talking to an agent, a client discovers what it can do."
explain "Every A2A agent publishes an Agent Card at /.well-known/agent-card.json"
echo

explain "→ Discovering the Calculator Agent..."
echo
agent_card=$(curl -sf --connect-timeout 5 --max-time 10 "$PREFIX:5001/.well-known/agent-card.json" || true)
if [ -z "$agent_card" ]; then
  echo -e "${YELLOW}  (Calculator Agent not reachable on port 5001 — is it running?)${NC}"
else
  echo "$agent_card" | python3 -m json.tool
fi
echo
result "The client now knows: this agent does arithmetic, accepts text/plain,"
result "doesn't support streaming, and has a 'Calculator' skill."
pause

# ─────────────────────────────────────────────────────────────────
header "USE CASE 2: Simple Request/Response"
explain "The simplest A2A interaction: send a message, get an answer."
explain "Here a client asks the Calculator Agent to multiply two numbers."
echo

explain "→ Sending: multiply 7 8"
echo
response=$(send_message "$PREFIX:5001" "multiply 7 8" || true)
if [ -n "$response" ]; then
  echo "$response" | python3 -m json.tool
  echo
  answer=$(echo "$response" | extract_text)
  result "→ Result: $answer"
else
  echo -e "${YELLOW}  (Calculator Agent not reachable on port 5001)${NC}"
fi
echo
result "The agent completed the request and returned the result."
pause

# ─────────────────────────────────────────────────────────────────
header "USE CASE 3: Cross-Language Interoperability"
explain "A2A is language-agnostic. The same JSON-RPC call works with any agent,"
explain "regardless of whether it's written in .NET, Rust, or TypeScript."
echo

explain "→ Same message to three different agents:"
echo

for port_lang in "5000:.NET" "5003:Rust" "5004:TypeScript"; do
  port="${port_lang%%:*}"
  lang="${port_lang##*:}"
  echo -e "${BOLD}  $lang Agent (port $port):${NC}"
  response=$(send_message "$PREFIX:$port" "Hello, World!" 2>/dev/null || echo '{"error":{"message":"agent not running"}}')
  answer=$(echo "$response" | extract_text)
  echo "    → $answer"
  echo
done

result "All three agents respond to the exact same JSON-RPC request."
result "The protocol doesn't care what language the agent is written in."
pause

# ─────────────────────────────────────────────────────────────────
header "USE CASE 4: Skill-Based Routing"
explain "Agent Cards list skills. A client can discover multiple agents"
explain "and route requests based on which agent has the right skill."
echo

explain "→ Scanning all agents for their skills..."
echo
for port in 5000 5001 5002 5003 5004; do
  card=$(curl -sf --connect-timeout 3 --max-time 5 "$PREFIX:$port/.well-known/agent-card.json" 2>/dev/null || echo "")
  if [ -n "$card" ]; then
    name=$(echo "$card" | python3 -c "import json,sys; print(json.load(sys.stdin)['name'])" 2>/dev/null)
    skills=$(echo "$card" | python3 -c "
import json,sys
d = json.load(sys.stdin)
if 'skills' in d and d['skills']:
    print(', '.join(s['name'] + ': ' + s['description'] for s in d['skills']))
else:
    print('(none)')
" 2>/dev/null)
    echo -e "  ${BOLD}$name${NC} (port $port)"
    echo "    Skills: $skills"
    echo
  fi
done

result "A multi-agent system can query all Agent Cards and dispatch work"
result "to the right agent automatically based on skill metadata."
pause

# ─────────────────────────────────────────────────────────────────
header "USE CASE 5: Task Lifecycle"
explain "For longer operations, A2A uses Tasks with status tracking."
explain "The Task Agent demonstrates the lifecycle: submitted → working → completed."
echo

explain "→ Running a countdown task..."
echo
countdown_resp=$(send_message "$PREFIX:5002" "countdown 3" || true)
if [ -n "$countdown_resp" ]; then
  echo "$countdown_resp" | python3 -c "
import json, sys
r = json.load(sys.stdin)
result = r.get('result', {})
# Handle v1.0 wrapped task or v0.3 flat task
t = result.get('task', result) if 'task' in result else result
if 'id' in t:
    print(f'  Task ID: {t[\"id\"]}')
if 'status' in t:
    print(f'  Status:  {t[\"status\"][\"state\"]}')
parts = []
if 'artifacts' in t:
    for a in t['artifacts']:
        parts.extend(a.get('parts', []))
elif 'message' in result:
    parts = result['message'].get('parts', [])
for p in parts:
    if 'text' in p:
        print(f'  Result:  {p[\"text\"]}')
" 2>/dev/null
else
  echo -e "${YELLOW}  (Task Agent not reachable on port 5002)${NC}"
fi
echo

explain "→ Running a progress task..."
echo
progress_resp=$(send_message "$PREFIX:5002" "progress 5" || true)
if [ -n "$progress_resp" ]; then
  echo "$progress_resp" | python3 -c "
import json, sys
r = json.load(sys.stdin)
result = r.get('result', {})
t = result.get('task', result) if 'task' in result else result
if 'id' in t:
    print(f'  Task ID: {t[\"id\"]}')
if 'status' in t:
    print(f'  Status:  {t[\"status\"][\"state\"]}')
parts = []
if 'artifacts' in t:
    for a in t['artifacts']:
        parts.extend(a.get('parts', []))
elif 'message' in result:
    parts = result['message'].get('parts', [])
for p in parts:
    if 'text' in p:
        print(f'  Result:  {p[\"text\"]}')
" 2>/dev/null
else
  echo -e "${YELLOW}  (Task Agent not reachable on port 5002)${NC}"
fi
echo

result "Each task gets a unique ID and tracks its lifecycle."
result "In a production system, long-running tasks would use SSE streaming"
result "to push incremental updates to the client."
pause

# ─────────────────────────────────────────────────────────────────
header "USE CASE 6: Error Handling"
explain "A2A uses standard JSON-RPC error codes for consistent error handling."
echo

explain "→ Calling a method that doesn't exist..."
echo
error_resp=$(curl -sf --connect-timeout 5 --max-time 10 -X POST "$PREFIX:5000/" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":"1","method":"nonexistent/method"}' || true)
if [ -n "$error_resp" ]; then
  echo "$error_resp" | python3 -m json.tool
else
  echo -e "${YELLOW}  (Echo Agent not reachable on port 5000)${NC}"
fi
echo

explain "→ Invalid calculator input..."
echo
bad_resp=$(send_message "$PREFIX:5001" "badcommand" || true)
if [ -n "$bad_resp" ]; then
  echo "$bad_resp" | python3 -m json.tool
else
  echo -e "${YELLOW}  (Calculator Agent not reachable on port 5001)${NC}"
fi
echo

result "Errors follow JSON-RPC 2.0 conventions: -32601 (method not found),"
result "-32602 (invalid params), -32000 (application error), etc."

echo
echo -e "${BOLD}"
echo "╔══════════════════════════════════════════════╗"
echo "║              Demo Complete!                  ║"
echo "║                                              ║"
echo "║  Key takeaways:                              ║"
echo "║  • Agents self-describe via Agent Cards      ║"
echo "║  • Communication uses standard JSON-RPC      ║"
echo "║  • Any language can implement A2A            ║"
echo "║  • Skills enable intelligent routing         ║"
echo "║  • Tasks track long-running operations       ║"
echo "║  • Errors follow standard conventions        ║"
echo "╚══════════════════════════════════════════════╝"
echo -e "${NC}"
