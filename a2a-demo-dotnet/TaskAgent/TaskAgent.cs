using A2A;

namespace TaskAgent;

public sealed class TaskAgent : IAgentHandler
{
    public async Task ExecuteAsync(RequestContext context, AgentEventQueue eventQueue, CancellationToken cancellationToken)
    {
        var updater = new TaskUpdater(eventQueue, context.TaskId, context.ContextId);

        try
        {
            var parts = context.UserText?.Split(' ', StringSplitOptions.RemoveEmptyEntries);
            var command = parts is { Length: > 0 } ? parts[0].ToLowerInvariant() : "";

            switch (command)
            {
                case "countdown":
                    await RunCountdown(updater, parts, cancellationToken);
                    break;
                case "progress":
                    await RunProgress(updater, parts, cancellationToken);
                    break;
                default:
                    var responder = new MessageResponder(eventQueue, context.ContextId);
                    await responder.ReplyAsync(
                        "Supported commands:\n  countdown <seconds>  — countdown with streaming updates\n  progress <steps>     — progress bar with streaming updates",
                        cancellationToken: cancellationToken);
                    break;
            }
        }
        catch (Exception ex)
        {
            await updater.FailAsync(
                new Message { Role = Role.Agent, Parts = [Part.FromText($"Error: {ex.Message}")] },
                cancellationToken: cancellationToken);
        }
    }

    private async Task RunCountdown(TaskUpdater updater, string[] parts, CancellationToken ct)
    {
        if (parts.Length < 2 || !int.TryParse(parts[1], out var seconds) || seconds is <= 0 or > 30)
        {
            await updater.CompleteAsync(
                new Message { Role = Role.Agent, Parts = [Part.FromText("Usage: countdown <seconds> (1-30)")] },
                cancellationToken: ct);
            return;
        }

        await updater.SubmitAsync(cancellationToken: ct);
        await updater.StartWorkAsync(
            new Message { Role = Role.Agent, Parts = [Part.FromText($"Starting countdown from {seconds}...")] },
            cancellationToken: ct);

        for (int i = seconds; i >= 0; i--)
        {
            await Task.Delay(1000, ct);
            await updater.AddArtifactAsync([Part.FromText($"T-minus {i}...")], cancellationToken: ct);
        }

        await updater.CompleteAsync(
            new Message { Role = Role.Agent, Parts = [Part.FromText($"Countdown from {seconds} complete!")] },
            cancellationToken: ct);
    }

    private async Task RunProgress(TaskUpdater updater, string[] parts, CancellationToken ct)
    {
        if (parts.Length < 2 || !int.TryParse(parts[1], out var steps) || steps is <= 0 or > 50)
        {
            await updater.CompleteAsync(
                new Message { Role = Role.Agent, Parts = [Part.FromText("Usage: progress <steps> (1-50)")] },
                cancellationToken: ct);
            return;
        }

        await updater.SubmitAsync(cancellationToken: ct);
        await updater.StartWorkAsync(
            new Message { Role = Role.Agent, Parts = [Part.FromText($"Starting task with {steps} steps...")] },
            cancellationToken: ct);

        for (int i = 1; i <= steps; i++)
        {
            await Task.Delay(500, ct);
            var pct = (double)i / steps * 100;
            await updater.AddArtifactAsync([Part.FromText($"Step {i}/{steps} \u2014 {pct:F0}%")], cancellationToken: ct);
        }

        await updater.CompleteAsync(
            new Message { Role = Role.Agent, Parts = [Part.FromText($"Task completed: {steps}/{steps} steps (100%)")] },
            cancellationToken: ct);
    }

    public static AgentCard GetAgentCard(string agentUrl) =>
        new()
        {
            Name = "Task Agent (.NET)",
            Description = "Long-running tasks with streaming updates. Supports countdown and progress.",
            Version = "1.0.0",
            SupportedInterfaces =
            [
                new AgentInterface
                {
                    Url = $"{agentUrl}/",
                    ProtocolBinding = "JSONRPC",
                    ProtocolVersion = "1.0",
                }
            ],
            DefaultInputModes = ["text/plain"],
            DefaultOutputModes = ["text/plain"],
            Capabilities = new AgentCapabilities
            {
                Streaming = true,
                PushNotifications = false,
            },
            Skills =
            [
                new AgentSkill
                {
                    Id = "countdown",
                    Name = "Countdown",
                    Description = "Countdown timer. Format: countdown <seconds>",
                    Tags = ["countdown", "streaming", "task"],
                },
                new AgentSkill
                {
                    Id = "progress",
                    Name = "Progress",
                    Description = "Progress tracker. Format: progress <steps>",
                    Tags = ["progress", "streaming", "task"],
                }
            ],
        };
}
