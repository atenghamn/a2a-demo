use axum::{
    extract::Json,
    response::IntoResponse,
    routing::{get, post},
    Router,
};
use serde::{Deserialize, Serialize};
use tower_http::cors::{Any, CorsLayer};
use uuid::Uuid;

// ===== A2A Protocol Types =====

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(tag = "type")]
enum Part {
    #[serde(rename = "text")]
    Text { text: String },
    #[serde(rename = "file")]
    File { file: FileContent },
}

#[derive(Debug, Clone, Serialize, Deserialize)]
struct FileContent {
    #[serde(skip_serializing_if = "Option::is_none")]
    name: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    mime_type: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    bytes: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    uri: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
struct Message {
    role: String,
    message_id: String,
    parts: Vec<Part>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
struct AgentSkill {
    id: String,
    name: String,
    description: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    tags: Option<Vec<String>>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
struct AgentCapabilities {
    #[serde(default)]
    streaming: bool,
    #[serde(default, rename = "pushNotifications")]
    push_notifications: bool,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
struct AgentCard {
    name: String,
    description: String,
    version: String,
    url: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    capabilities: Option<AgentCapabilities>,
    #[serde(skip_serializing_if = "Option::is_none")]
    skills: Option<Vec<AgentSkill>>,
    #[serde(skip_serializing_if = "Option::is_none")]
    default_input_modes: Option<Vec<String>>,
    #[serde(skip_serializing_if = "Option::is_none")]
    default_output_modes: Option<Vec<String>>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
struct TaskStatusUpdate {
    state: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    message: Option<Message>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
struct Artifact {
    #[serde(skip_serializing_if = "Option::is_none")]
    name: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    description: Option<String>,
    parts: Vec<Part>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
struct A2ATask {
    id: String,
    status: TaskStatusUpdate,
    #[serde(skip_serializing_if = "Option::is_none")]
    artifacts: Option<Vec<Artifact>>,
    #[serde(skip_serializing_if = "Option::is_none")]
    history: Option<Vec<Message>>,
}

// ===== JSON-RPC Types =====

#[derive(Debug, Deserialize)]
struct JsonRpcRequest {
    #[allow(dead_code)]
    jsonrpc: String,
    id: serde_json::Value,
    method: String,
    params: Option<serde_json::Value>,
}

#[derive(Debug, Serialize)]
struct JsonRpcResponse {
    jsonrpc: String,
    id: serde_json::Value,
    #[serde(skip_serializing_if = "Option::is_none")]
    result: Option<serde_json::Value>,
    #[serde(skip_serializing_if = "Option::is_none")]
    error: Option<JsonRpcError>,
}

#[derive(Debug, Serialize)]
struct JsonRpcError {
    code: i32,
    message: String,
}

#[derive(Debug, Deserialize)]
struct SendMessageParams {
    message: Message,
}

// ===== Agent Implementation =====

fn get_agent_card() -> AgentCard {
    AgentCard {
        name: "Echo Agent (Rust)".to_string(),
        description: "A simple echo agent implemented in Rust".to_string(),
        version: "1.0.0".to_string(),
        url: "http://localhost:5003".to_string(),
        capabilities: Some(AgentCapabilities {
            streaming: false,
            push_notifications: false,
        }),
        skills: Some(vec![AgentSkill {
            id: "echo".to_string(),
            name: "Echo".to_string(),
            description: "Echoes back the user message".to_string(),
            tags: Some(vec!["echo".to_string(), "test".to_string()]),
        }]),
        default_input_modes: Some(vec!["text/plain".to_string()]),
        default_output_modes: Some(vec!["text/plain".to_string()]),
    }
}

fn extract_text(message: &Message) -> String {
    message
        .parts
        .iter()
        .filter_map(|part| match part {
            Part::Text { text } => Some(text.as_str()),
            _ => None,
        })
        .collect::<Vec<_>>()
        .join(" ")
}

// ===== Handlers =====

async fn agent_card_handler() -> impl IntoResponse {
    Json(get_agent_card())
}

async fn health_handler() -> impl IntoResponse {
    Json(serde_json::json!({"status": "healthy", "timestamp": chrono_now()}))
}

fn chrono_now() -> String {
    // Simple ISO timestamp without chrono dependency
    let duration = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap_or_default();
    format!("{}s since epoch", duration.as_secs())
}

async fn jsonrpc_handler(Json(request): Json<JsonRpcRequest>) -> impl IntoResponse {
    if request.method == "SendMessage" {
        let params: SendMessageParams = match request.params {
            Some(p) => match serde_json::from_value(p) {
                Ok(params) => params,
                Err(e) => {
                    return Json(JsonRpcResponse {
                        jsonrpc: "2.0".to_string(),
                        id: request.id,
                        result: None,
                        error: Some(JsonRpcError {
                            code: -32602,
                            message: format!("Invalid params: {}", e),
                        }),
                    });
                }
            },
            None => {
                return Json(JsonRpcResponse {
                    jsonrpc: "2.0".to_string(),
                    id: request.id,
                    result: None,
                    error: Some(JsonRpcError {
                        code: -32602,
                        message: "Invalid params: message is required".to_string(),
                    }),
                });
            }
        };

        let incoming_text = extract_text(&params.message);
        let echo_text = format!("Echo (Rust): {}", incoming_text);

        let response_message = Message {
            role: "ROLE_AGENT".to_string(),
            message_id: Uuid::new_v4().to_string(),
            parts: vec![Part::Text {
                text: echo_text.clone(),
            }],
        };

        let task = A2ATask {
            id: Uuid::new_v4().to_string(),
            status: TaskStatusUpdate {
                state: "completed".to_string(),
                message: None,
            },
            artifacts: Some(vec![Artifact {
                name: None,
                description: None,
                parts: vec![Part::Text { text: echo_text }],
            }]),
            history: Some(vec![params.message, response_message]),
        };

        Json(JsonRpcResponse {
            jsonrpc: "2.0".to_string(),
            id: request.id,
            result: Some(serde_json::to_value(task).unwrap()),
            error: None,
        })
    } else {
        Json(JsonRpcResponse {
            jsonrpc: "2.0".to_string(),
            id: request.id,
            result: None,
            error: Some(JsonRpcError {
                code: -32601,
                message: format!("Method not found: {}", request.method),
            }),
        })
    }
}

#[tokio::main]
async fn main() {
    let cors = CorsLayer::new()
        .allow_origin(Any)
        .allow_methods(Any)
        .allow_headers(Any);

    let app = Router::new()
        .route("/.well-known/agent-card.json", get(agent_card_handler))
        .route("/health", get(health_handler))
        .route("/", post(jsonrpc_handler))
        .layer(cors);

    let listener = tokio::net::TcpListener::bind("0.0.0.0:5003").await.unwrap();
    println!("A2A Rust Echo Agent listening on http://0.0.0.0:5003");
    println!("Agent card available at http://localhost:5003/.well-known/agent-card.json");
    axum::serve(listener, app).await.unwrap();
}
