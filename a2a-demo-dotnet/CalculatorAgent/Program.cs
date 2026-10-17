using A2A;
using A2A.AspNetCore;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddCors(options =>
{
    options.AddDefaultPolicy(policy =>
        policy.AllowAnyOrigin().AllowAnyMethod().AllowAnyHeader());
});

builder.Services.AddA2AAgent<CalculatorAgent.CalculatorAgent>(CalculatorAgent.CalculatorAgent.GetAgentCard("http://localhost:5001"));

var app = builder.Build();
app.UseCors();

app.MapGet("/health", () => Results.Ok(new { Status = "Healthy" }));
app.MapA2A("/");

var card = app.Services.GetRequiredService<AgentCard>();
app.MapWellKnownAgentCard(card);

Console.WriteLine("A2A Calculator Agent (.NET) listening on http://localhost:5001");
app.Run();
