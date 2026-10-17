# A2A Demo - .NET

Three A2A agents built with the official [A2A .NET SDK](https://github.com/a2aproject/a2a-dotnet) (`A2A.AspNetCore`), plus a client using the `A2A` client package. The SDK handles all protocol wiring — you just implement `IAgentHandler`.

## How it works

Each agent is ~20 lines of logic. The SDK provides:
- `IAgentHandler` — implement `ExecuteAsync` to handle messages
- `AddA2AAgent<T>()` — register your agent in DI
- `MapA2A("/")` — wire up the JSON-RPC endpoint
- `MapWellKnownAgentCard()` — serve the agent card at `/.well-known/agent-card.json`
- `MessageResponder` — reply to messages with `ReplyAsync()`

**Example (Echo Agent — the whole thing):**
```csharp
public class EchoAgent : IAgentHandler
{
    public async Task ExecuteAsync(RequestContext context, AgentEventQueue eventQueue, CancellationToken ct)
    {
        var responder = new MessageResponder(eventQueue, context.ContextId);
        await responder.ReplyAsync($"Echo: {context.UserText}", cancellationToken: ct);
    }
}
```

## Agents

| Agent | Port | What it does |
|-------|------|-------------|
| Echo Agent | 5000 | Echoes messages back |
| Calculator Agent | 5001 | `add 5 3`, `multiply 7 8`, etc. |
| Task Agent | 5002 | `countdown 5`, `progress 10` with streaming |

## Run

```bash
cd EchoAgent && dotnet run                            # port 5000
cd CalculatorAgent && dotnet run                      # port 5001
cd TaskAgent && dotnet run                            # port 5002
cd ClientDemo && dotnet run -- http://localhost:5000   # client
```

## Client

The client uses `A2ACardResolver` to discover agents and `A2AClient` to send messages:

```csharp
var card = await new A2ACardResolver(new Uri(url)).GetAgentCardAsync();
var client = new A2AClient(new Uri(card.Url));
var response = await client.SendMessageAsync(new MessageSendParams { ... });
```

## Prerequisites

- .NET 8.0 SDK ([download](https://dotnet.microsoft.com/download))

## SDK

- **Server**: [`A2A.AspNetCore` 1.0.0-preview2](https://www.nuget.org/packages/A2A.AspNetCore)
- **Client**: [`A2A` 1.0.0-preview2](https://www.nuget.org/packages/A2A)
- **Source**: [github.com/a2aproject/a2a-dotnet](https://github.com/a2aproject/a2a-dotnet)
