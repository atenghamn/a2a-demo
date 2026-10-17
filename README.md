# A2A Protocol Demo

A working demonstration of the [Agent-to-Agent (A2A) protocol](https://google.github.io/A2A/) with agents in .NET, Rust, and TypeScript. The .NET agents use the official [A2A .NET SDK](https://github.com/a2aproject/a2a-dotnet); the Rust and TypeScript agents implement the protocol from scratch so you can see exactly how it works.

## Quick Start

```bash
docker compose up
./demo.sh          # interactive walkthrough
./test-curl.sh     # automated tests
```

Or run agents individually:

```bash
cd a2a-demo-dotnet/EchoAgent && dotnet run
cd a2a-demo-rust/agent && cargo run
cd a2a-demo-typescript/agent && npm install && npm run build && npm start
```

## Agents

| Agent | Port | Language | Framework |
|-------|------|----------|-----------|
| Echo Agent | 5000 | .NET | ASP.NET Core (A2A SDK) |
| Calculator Agent | 5001 | .NET | ASP.NET Core (A2A SDK) |
| Task Agent | 5002 | .NET | ASP.NET Core (A2A SDK, streaming) |
| Echo Agent | 5003 | Rust | Axum (no SDK) |
| Echo Agent | 5004 | TypeScript | Express (no SDK) |

## Project Structure

```
a2a-demo/
├── a2a-demo-dotnet/          # .NET agents (A2A.AspNetCore SDK)
│   ├── EchoAgent/            # Simple echo (port 5000)
│   ├── CalculatorAgent/      # Arithmetic (port 5001)
│   ├── TaskAgent/            # Streaming tasks (port 5002)
│   └── ClientDemo/           # CLI client
├── a2a-demo-rust/
│   ├── agent/                # Echo agent (port 5003)
│   └── client/               # CLI client
├── a2a-demo-typescript/
│   ├── agent/                # Echo agent (port 5004)
│   └── client/               # CLI client
├── slides/                   # Lightning talk (bash scripts)
├── docker-compose.yml
├── demo.sh                   # Interactive walkthrough
└── test-curl.sh              # Automated test suite
```

## Prerequisites

| Requirement | Version |
|-------------|---------|
| .NET | 8.0+ |
| Rust | 1.75+ |
| Node.js | 18+ |
| Docker | 20+ (optional) |

## Further Reading

- [A2A Protocol Specification](https://google.github.io/A2A/)
- [Architecture deep-dive](ARCHITECTURE.md)
