using A2A;

Console.WriteLine("A2A Protocol Demo Client (.NET)");
Console.WriteLine("================================\n");

if (args.Length == 0)
{
    Console.WriteLine("Usage: dotnet run -- <agent-url>");
    Console.WriteLine("Example: dotnet run -- http://localhost:5000\n");
    Console.WriteLine("Available agents:");
    Console.WriteLine("  Echo Agent (.NET):       http://localhost:5000");
    Console.WriteLine("  Calculator Agent (.NET): http://localhost:5001");
    Console.WriteLine("  Task Agent (.NET):       http://localhost:5002");
    Console.WriteLine("  Echo Agent (Rust):       http://localhost:5003");
    Console.WriteLine("  Echo Agent (TypeScript): http://localhost:5004");
    return;
}

var agentUrl = args[0];
Console.WriteLine($"Connecting to agent at: {agentUrl}\n");

try
{
    // Step 1: Discover the agent
    Console.WriteLine("Step 1: Discovering agent capabilities...");
    var cardResolver = new A2ACardResolver(new Uri(agentUrl));
    var agentCard = await cardResolver.GetAgentCardAsync();

    Console.WriteLine($"  Name:        {agentCard.Name}");
    Console.WriteLine($"  Description: {agentCard.Description}");
    Console.WriteLine($"  Version:     {agentCard.Version}");
    Console.WriteLine($"  Skills:      {string.Join(", ", agentCard.Skills?.Select(s => s.Name) ?? [])}");
    Console.WriteLine($"  Streaming:   {agentCard.Capabilities?.Streaming ?? false}\n");

    // Step 2: Create client
    Console.WriteLine("Step 2: Creating A2A client...");
    using var httpClient = new HttpClient();
    var client = A2AClientFactory.Create(agentCard, httpClient);
    Console.WriteLine("  Client created.\n");

    // Step 3: Send a message
    Console.Write("Step 3: Enter your message: ");
    var userMessage = Console.ReadLine() ?? "Hello, Agent!";

    var response = await client.SendMessageAsync(userMessage, Role.User);

    switch (response.PayloadCase)
    {
        case SendMessageResponseCase.Message:
        {
            var text = string.Join(" ", response.Message!.Parts
                .Where(p => p.ContentCase == PartContentCase.Text)
                .Select(p => p.Text));
            Console.WriteLine($"\n  Agent says: {text}");
            break;
        }
        case SendMessageResponseCase.Task:
            Console.WriteLine($"\n  Task ID: {response.Task!.Id}");
            Console.WriteLine($"  Status:  {response.Task.Status?.State}");
            break;
        case SendMessageResponseCase.None:
            break;
        default:
            Console.WriteLine($"\n  Response: {response}");
            break;
    }

    Console.WriteLine("\nDone!");
}
catch (Exception ex)
{
    Console.WriteLine($"\nError: {ex.Message}");
}
