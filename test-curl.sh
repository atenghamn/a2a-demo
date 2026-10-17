#!/usr/bin/env bash
# A2A Protocol Demo - Automated test suite
# Tests agent card discovery and message exchange for all agents.
#
# Usage: ./test-curl.sh [base-url-prefix]
# Default: http://localhost

set -euo pipefail

PREFIX="${1:-http://localhost}"
PASS=0
FAIL=0

green() { printf '\033[32m%s\033[0m\n' "$*"; }
red() { printf '\033[31m%s\033[0m\n' "$*"; }
bold() { printf '\033[1m%s\033[0m\n' "$*"; }

test_agent_card() {
  local name="$1" url="$2"
  bold "--- $name: Agent Card ---"
  if curl -sf "$url/.well-known/agent-card.json" | python3 -m json.tool 2>/dev/null; then
    green "  PASS"
    PASS=$((PASS + 1))
  else
    red "  FAIL - could not fetch agent card from $url"
    FAIL=$((FAIL + 1))
  fi
  echo
}

test_message() {
  local name="$1" url="$2" message="$3" expect="$4"
  bold "--- $name: SendMessage ---"
  local response
  local msg_id="msg-$(date +%s%N)"
  response=$(curl -sf -X POST "$url" \
    -H "Content-Type: application/json" \
    -d "{\"jsonrpc\":\"2.0\",\"id\":\"1\",\"method\":\"SendMessage\",\"params\":{\"message\":{\"role\":\"ROLE_USER\",\"messageId\":\"$msg_id\",\"parts\":[{\"type\":\"text\",\"text\":\"$message\"}]}}}" 2>&1) || true

  if echo "$response" | grep -q "$expect"; then
    echo "$response" | python3 -m json.tool 2>/dev/null || echo "$response"
    green "  PASS (contains '$expect')"
    PASS=$((PASS + 1))
  else
    echo "  Response: $response"
    red "  FAIL (expected '$expect')"
    FAIL=$((FAIL + 1))
  fi
  echo
}

bold "=========================================="
bold "  A2A Protocol Demo - Test Suite"
bold "=========================================="
echo

# .NET Echo Agent (port 5000)
test_agent_card "Echo Agent (.NET)" "$PREFIX:5000"
test_message "Echo Agent (.NET)" "$PREFIX:5000" "Hello from test" "Echo:"

# .NET Calculator Agent (port 5001)
test_agent_card "Calculator Agent (.NET)" "$PREFIX:5001"
test_message "Calculator Agent (.NET)" "$PREFIX:5001" "add 5 3" "8"
test_message "Calculator Multiply" "$PREFIX:5001" "multiply 7 8" "56"
test_message "Calculator Divide" "$PREFIX:5001" "divide 20 4" "5"

# .NET Task Agent (port 5002)
test_agent_card "Task Agent (.NET)" "$PREFIX:5002"
test_message "Task Countdown" "$PREFIX:5002" "countdown 3" "complete"
test_message "Task Progress" "$PREFIX:5002" "progress 5" "100"

# Rust Echo Agent (port 5003)
test_agent_card "Echo Agent (Rust)" "$PREFIX:5003"
test_message "Echo Agent (Rust)" "$PREFIX:5003" "Hello from test" "Echo (Rust):"

# TypeScript Echo Agent (port 5004)
test_agent_card "Echo Agent (TypeScript)" "$PREFIX:5004"
test_message "Echo Agent (TypeScript)" "$PREFIX:5004" "Hello from test" "Echo (TypeScript):"

# verify all agent cards follow same schema
bold "--- Cross-Language: Agent Card schema consistency ---"
CONSISTENT=true
for port in 5000 5001 5002 5003 5004; do
  card=$(curl -sf "$PREFIX:$port/.well-known/agent-card.json" 2>/dev/null || echo "")
  if [ -n "$card" ]; then
    has_fields=$(echo "$card" | python3 -c "
import json,sys
d = json.load(sys.stdin)
required = ['name','description','version','skills']
missing = [f for f in required if f not in d]
print('ok' if not missing else 'missing: ' + ', '.join(missing))
" 2>/dev/null)
    if [ "$has_fields" = "ok" ]; then
      echo "  Port $port: all required fields present"
    else
      echo "  Port $port: $has_fields"
      CONSISTENT=false
    fi
  fi
done
if $CONSISTENT; then
  green "  PASS"
  PASS=$((PASS + 1))
else
  red "  FAIL"
  FAIL=$((FAIL + 1))
fi
echo

bold "=========================================="
bold "  Results: $PASS passed, $FAIL failed"
bold "=========================================="

if [ "$FAIL" -eq 0 ]; then
  green "All tests passed!"
else
  red "Some tests failed."
fi
exit "$FAIL"
