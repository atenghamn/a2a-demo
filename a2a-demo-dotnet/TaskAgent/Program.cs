using A2A;
using A2A.AspNetCore;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddCors(options =>
{
    options.AddDefaultPolicy(policy =>
        policy.AllowAnyOrigin().AllowAnyMethod().AllowAnyHeader());
});

builder.Services.AddA2AAgent<TaskAgent.TaskAgent>(TaskAgent.TaskAgent.GetAgentCard("http://localhost:5002"));

var app = builder.Build();
app.UseCors();

app.MapGet("/health", () => Results.Ok(new { Status = "Healthy" }));
app.MapA2A("/");

var card = app.Services.GetRequiredService<AgentCard>();
app.MapWellKnownAgentCard(card);

Console.WriteLine("A2A Task Agent (.NET) listening on http://localhost:5002");
app.Run();
