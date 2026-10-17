# A2A Demo - Rust

I'm 99% that this isn't the optimal way to write Rust so dont take this as any best practice  

This is an A2A echo agent and client built with Axum. All A2A protocol types are defined inline — no external A2A SDK crates, only standard crates.io dependencies.

## Agent (port 5003)

```bash
cd agent && cargo run
```

Echoes back received messages with `Echo (Rust): ` prefix.

## Client

```bash
cd client && cargo run -- http://localhost:5003
```

Works with any A2A agent (including .NET and TypeScript agents).

## Dependencies

- **Agent**: axum, tokio, serde, serde_json, tower-http, uuid
- **Client**: reqwest, tokio, serde, serde_json

## Prerequisites

- Rust 1.75 or later (install via [rustup.rs](https://rustup.rs/))
