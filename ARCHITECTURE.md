# A2A Protocol Architecture

## Protocol Layers

1. **Data Model** — Messages, Parts, Tasks, Agent Cards, Artifacts
2. **Operations** — `message/send`, agent card discovery
3. **Transport** — JSON-RPC 2.0 over HTTP

## Agent Card

Every agent exposes `/.well-known/agent-card.json`:

```json
{
  "name": "Calculator Agent (.NET)",
  "url": "http://localhost:5001",
  "capabilities": { "streaming": false, "pushNotifications": false },
  "skills": [{ "id": "calculator", "name": "Calculator", "description": "Format: <operation> <num1> <num2>" }],
  "defaultInputModes": ["text/plain"],
  "defaultOutputModes": ["text/plain"]
}
```

Clients fetch this first to discover what an agent can do — similar to `/.well-known/openid-configuration`.

## Message Exchange

Messages have a role and parts:

```json
{ "role": "user", "parts": [{ "type": "text", "text": "add 5 3" }] }
```

Wrapped in a JSON-RPC 2.0 request:

```json
{
  "jsonrpc": "2.0", "id": "1", "method": "message/send",
  "params": { "message": { "role": "user", "parts": [{ "type": "text", "text": "add 5 3" }] } }
}
```

The agent responds with a Task:

```json
{
  "jsonrpc": "2.0", "id": "1",
  "result": {
    "id": "550e8400-...",
    "status": { "state": "completed" },
    "artifacts": [{ "parts": [{ "type": "text", "text": "5 + 3 = 8" }] }]
  }
}
```

## Task Lifecycle

```
submitted → working → completed (or failed / canceled)
```

## Communication Flow

```
1. Discovery:   GET /.well-known/agent-card.json → AgentCard
2. Message:     POST / (JSON-RPC message/send)   → Task
```

## Error Codes

| Code | Meaning |
|------|---------|
| -32700 | Parse error |
| -32600 | Invalid request |
| -32601 | Method not found |
| -32602 | Invalid params |
| -32000 | Application error |

## Security

This demo is for local development only — no auth, no TLS, CORS allows all origins.
