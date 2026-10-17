FROM rust:1.89 AS builder

WORKDIR /app
# Copy workspace files
COPY Cargo.toml ./Cargo.toml
COPY agent/ ./agent/
# Create a dummy client so workspace resolves
RUN mkdir -p client/src && echo "fn main() {}" > client/src/main.rs
COPY client/Cargo.toml ./client/Cargo.toml

RUN cargo build --release -p a2a-demo-rust-agent

FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y ca-certificates && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY --from=builder /app/target/release/a2a-demo-rust-agent /app/a2a-demo-rust-agent

EXPOSE 5003
CMD ["/app/a2a-demo-rust-agent"]
