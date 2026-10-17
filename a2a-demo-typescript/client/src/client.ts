import crypto from 'crypto';
import * as readline from 'readline';

// Inline A2A types (no SDK dependency)
interface TextPart {
  type: 'text';
  text: string;
}

interface Part {
  type: string;
  text?: string;
}

interface Message {
  role: string;
  messageId: string;
  parts: Part[];
}

interface AgentCard {
  name: string;
  description: string;
  version: string;
  url: string;
  capabilities?: { streaming?: boolean; pushNotifications?: boolean };
  skills?: { id: string; name: string; description: string; tags?: string[] }[];
  defaultInputModes?: string[];
  defaultOutputModes?: string[];
}

interface JsonRpcRequest {
  jsonrpc: '2.0';
  id: string | number;
  method: string;
  params?: any;
}

interface JsonRpcResponse {
  jsonrpc: '2.0';
  id: string | number;
  result?: any;
  error?: { code: number; message: string; data?: any };
}

interface SendMessageResponse {
  id: string;
  status: { state: string; message?: Message };
  artifacts?: { name?: string; description?: string; parts: Part[] }[];
  history?: Message[];
}

async function fetchAgentCard(baseUrl: string): Promise<AgentCard> {
  const cardUrl = `${baseUrl.replace(/\/$/, '')}/.well-known/agent-card.json`;
  const response = await fetch(cardUrl);
  if (!response.ok) {
    throw new Error(`Failed to fetch agent card: ${response.status} ${response.statusText}`);
  }
  return (await response.json()) as AgentCard;
}

async function sendMessage(agentUrl: string, message: Message): Promise<SendMessageResponse> {
  const rpcRequest: JsonRpcRequest = {
    jsonrpc: '2.0',
    id: 1,
    method: 'SendMessage',
    params: { message },
  };

  const response = await fetch(agentUrl, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(rpcRequest),
  });

  if (!response.ok) {
    throw new Error(`HTTP error: ${response.status} ${response.statusText}`);
  }

  const rpcResponse = (await response.json()) as JsonRpcResponse;

  if (rpcResponse.error) {
    throw new Error(`JSON-RPC error (${rpcResponse.error.code}): ${rpcResponse.error.message}`);
  }

  return rpcResponse.result as SendMessageResponse;
}

function readlineQuestion(query: string): Promise<string> {
  const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
  });

  return new Promise((resolve) => {
    rl.question(query, (answer) => {
      rl.close();
      resolve(answer);
    });
  });
}

async function main() {
  console.log('A2A Protocol Demo Client (TypeScript)');
  console.log('=====================================\n');

  const args = process.argv.slice(2);

  if (args.length === 0) {
    console.log('Usage: npm start -- <agent-url>');
    console.log('Example: npm start -- http://localhost:5004');
    console.log('\nAvailable agents:');
    console.log('  - TypeScript Echo Agent: http://localhost:5004');
    console.log('  - Rust Echo Agent: http://localhost:5003');
    console.log('  - .NET Echo Agent: http://localhost:5000');
    console.log('  - .NET Calculator Agent: http://localhost:5001');
    console.log('  - .NET Task Agent: http://localhost:5002');
    return;
  }

  const agentBaseUrl = args[0];
  console.log(`Connecting to agent at: ${agentBaseUrl}\n`);

  try {
    // Step 1: Discover the agent card
    console.log('Step 1: Discovering agent capabilities...');
    const agentCard = await fetchAgentCard(agentBaseUrl);
    console.log(`  Agent Name: ${agentCard.name}`);
    console.log(`  Description: ${agentCard.description}`);
    console.log(`  Version: ${agentCard.version}`);
    if (agentCard.skills) {
      console.log(`  Skills: ${agentCard.skills.map((s) => s.name).join(', ')}`);
    }
    if (agentCard.capabilities) {
      console.log(`  Streaming: ${agentCard.capabilities.streaming}`);
    }
    console.log();

    // Step 2: Send a message
    console.log('Step 2: Sending a message to the agent...');
    const userText = (await readlineQuestion('  Enter your message: ')) || 'Hello, Agent!';

    const userMessage: Message = {
      role: 'ROLE_USER',
      messageId: crypto.randomUUID(),
      parts: [{ type: 'text', text: userText }],
    };

    const result = await sendMessage(agentCard.url, userMessage);

    // Step 3: Display the response
    console.log(`\n  Task ID: ${result.id}`);
    console.log(`  Status: ${result.status.state}`);

    if (result.artifacts && result.artifacts.length > 0) {
      for (const artifact of result.artifacts) {
        const textParts = artifact.parts.filter(
          (p): p is TextPart => p.type === 'text' && typeof p.text === 'string'
        );
        for (const part of textParts) {
          console.log(`  Agent Response: ${part.text}`);
        }
      }
    }

    console.log('\nDemo completed successfully!');
  } catch (error) {
    console.error(`\nError: ${error}`);
  }
}

main();
