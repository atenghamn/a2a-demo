# A2A Demo - TypeScript

An A2A echo agent and client built with Express. All A2A protocol types are defined inline — no SDK package needed, only Express for the HTTP server.
If this was more than a demo project I would pick the [official skd](https://github.com/a2aproject/a2a-js)

I've ```console.log``` the shit out of the client for demo purpose

## Agent (port 5004)

```bash
cd agent
npm install
npm run build
npm start
```

Echoes back received messages with `Echo (TypeScript): ` prefix.

## Client

```bash
cd client
npm run build
npm start -- http://localhost:5004
```

Uses Node.js built-in `fetch` — no HTTP dependencies needed. Works with any A2A agent.

## Project Structure

```
agent/src/
  a2a-types.ts    # A2A protocol type definitions
  agent-card.ts   # Agent card configuration
  executor.ts     # Echo logic
  server.ts       # Express server + JSON-RPC handler

client/src/
  client.ts       # Standalone A2A client (fetch-based)
```

## Prerequisites

- Node.js 18 or later
