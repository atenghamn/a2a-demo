use serde::{Deserialize, Serialize};
use std::io::{self, Write};

// ===== A2A Protocol Types (subset needed by client) =====

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(tag = "type")]
enum Part {
    #[serde(rename = "text")]
    Text { text: String },
    #[serde(rename = "file")]
    File { file: serde_json::Value },
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
struct Message {
    role: String,
    message_id: String,
    parts: Vec<Part>,
}

#[derive(Debug, Clone, Deserialize)]
#[serde(rename_all = "camelCase")]
struct AgentCard {
    name: String,
    description: String,
    version: String,
    url: String,
    #[serde(default)]
    capabilities: Option<AgentCapabilities>,
    #[serde(default)]
    skills: Option<Vec<AgentSkill>>,
}

#[derive(Debug, Clone, Deserialize)]
struct AgentCapabilities {
    #[serde(default)]
    streaming: bool,
}

#[derive(Debug, Clone, Deserialize)]
struct AgentSkill {
    name: String,
    #[allow(dead_code)]
    id: String,
}

#[derive(Debug, Serialize)]
struct JsonRpcRequest {
    jsonrpc: String,
    id: serde_json::Value,
    method: String,
    params: serde_json::Value,
}

#[derive(Debug, Deserialize)]
struct JsonRpcResponse {
    #[allow(dead_code)]
    jsonrpc: String,
    #[allow(dead_code)]
    id: serde_json::Value,
    result: Option<serde_json::Value>,
    error: Option<JsonRpcError>,
}

#[derive(Debug, Deserialize)]
struct JsonRpcError {
    code: i32,
    message: String,
}

#[derive(Debug, Deserialize)]
struct A2ATask {
    id: String,
    status: TaskStatusUpdate,
    #[serde(default)]
    artifacts: Option<Vec<Artifact>>,
}

#[derive(Debug, Deserialize)]
struct TaskStatusUpdate {
    state: String,
    #[serde(default)]
    message: Option<Message>,
}

#[derive(Debug, Deserialize)]
struct Artifact {
    parts: Vec<Part>,
}

// ===== Client Implementation =====

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    println!("A2A Protocol Demo Client (Rust)");
    println!("================================\n");

    let args: Vec<String> = std::env::args().collect();

    if args.len() < 2 {
        println!("Usage: cargo run -- <agent-url>");
        println!("Example: cargo run -- http://localhost:5003\n");
        println!("Available agents:");
        println!("  Echo Agent (Rust):       http://localhost:5003");
        println!("  Echo Agent (.NET):       http://localhost:5000");
        println!("  Calculator Agent (.NET): http://localhost:5001");
        println!("  Task Agent (.NET):       http://localhost:5002");
        println!("  Echo Agent (TypeScript): http://localhost:5004");
        return Ok(());
    }

    let agent_url = args[1].trim_end_matches('/');
    println!("Connecting to agent at: {}\n", agent_url);

    let client = reqwest::Client::new();

    // Step 1: Discover the agent card
    println!("Step 1: Discovering agent capabilities...");
    let card_url = format!("{}/.well-known/agent-card.json", agent_url);
    let agent_card: AgentCard = client.get(&card_url).send().await?.json().await?;

    println!("  Name:        {}", agent_card.name);
    println!("  Description: {}", agent_card.description);
    println!("  Version:     {}", agent_card.version);
    if let Some(skills) = &agent_card.skills {
        let names: Vec<&str> = skills.iter().map(|s| s.name.as_str()).collect();
        println!("  Skills:      {}", names.join(", "));
    }
    if let Some(caps) = &agent_card.capabilities {
        println!("  Streaming:   {}", caps.streaming);
    }
    println!();

    // Step 2: Send a message
    print!("Step 2: Enter your message: ");
    io::stdout().flush()?;

    let mut user_input = String::new();
    io::stdin().read_line(&mut user_input)?;
    let user_input = user_input.trim();
    let user_input = if user_input.is_empty() {
        "Hello, Agent!"
    } else {
        user_input
    };

    println!("\nSending: \"{}\"", user_input);

    let rpc_request = JsonRpcRequest {
        jsonrpc: "2.0".to_string(),
        id: serde_json::Value::String("1".to_string()),
        method: "SendMessage".to_string(),
        params: serde_json::json!({
            "message": {
                "role": "ROLE_USER",
                "messageId": format!("msg-{}", uuid::Uuid::new_v4()),
                "parts": [{"text": user_input}]
            }
        }),
    };

    // Send to the agent's URL (root path)
    let target_url = &agent_card.url;
    let response: JsonRpcResponse = client
        .post(target_url)
        .json(&rpc_request)
        .send()
        .await?
        .json()
        .await?;

    if let Some(error) = response.error {
        println!("\nError [{}]: {}", error.code, error.message);
        return Ok(());
    }

    if let Some(result) = response.result {
        let task: A2ATask = serde_json::from_value(result)?;
        println!("\nTask ID: {}", task.id);
        println!("Status:  {}", task.status.state);

        if let Some(artifacts) = task.artifacts {
            for artifact in &artifacts {
                for part in &artifact.parts {
                    if let Part::Text { text } = part {
                        println!("Response: {}", text);
                    }
                }
            }
        } else if let Some(msg) = task.status.message {
            for part in &msg.parts {
                if let Part::Text { text } = part {
                    println!("Response: {}", text);
                }
            }
        }
    }

    println!("\nDemo completed successfully!");
    Ok(())
}
