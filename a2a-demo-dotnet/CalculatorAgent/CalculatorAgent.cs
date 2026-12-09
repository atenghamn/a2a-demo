using A2A;

namespace CalculatorAgent;

public sealed class CalculatorAgent : IAgentHandler
{
    public async Task ExecuteAsync(RequestContext context, AgentEventQueue eventQueue, CancellationToken cancellationToken)
    {
        var responder = new MessageResponder(eventQueue, context.ContextId);
        
        try
        {
            if (context.UserText is null)
            {
                await responder.ReplyAsync("No user input, dont expect miracles...", cancellationToken: cancellationToken);
                return;
            }
            var result = Calculate(context.UserText);
            await responder.ReplyAsync(result, cancellationToken: cancellationToken);
        }
        catch (Exception ex)
        {
            await responder.ReplyAsync($"Error: {ex.Message}", cancellationToken: cancellationToken);
        }
    }

    private static string Calculate(string input)
    {
        var parts = input.Split(' ', StringSplitOptions.RemoveEmptyEntries);

        if (parts.Length < 3)
            throw new ArgumentException("Usage: <operation> <num1> <num2>. Example: add 5 3");

        var operation = parts[0].ToLowerInvariant();
        if (!double.TryParse(parts[1], out var num1) || !double.TryParse(parts[2], out var num2))
            throw new ArgumentException("Invalid numbers. Provide valid numeric values.");

        return operation switch
        {
            "add" => $"{num1} + {num2} = {num1 + num2}",
            "subtract" => $"{num1} - {num2} = {num1 - num2}",
            "multiply" => $"{num1} * {num2} = {num1 * num2}",
            "divide" when num2 != 0 => $"{num1} / {num2} = {num1 / num2}",
            "divide" => throw new DivideByZeroException("Cannot divide by zero"),
            _ => throw new ArgumentException($"Unknown operation: {operation}. Supported: add, subtract, multiply, divide")
        };
    }

    public static AgentCard GetAgentCard(string agentUrl) =>
        new()
        {
            Name = "Calculator Agent (.NET)",
            Description = "Performs basic arithmetic: add, subtract, multiply, divide.",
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
                Streaming = false,
                PushNotifications = false,
            },
            Skills =
            [
                new AgentSkill
                {
                    Id = "calculator",
                    Name = "Calculator",
                    Description = "Arithmetic operations. Format: <operation> <num1> <num2>",
                    Tags = ["calculator", "math", "arithmetic"],
                }
            ],
        };
}
