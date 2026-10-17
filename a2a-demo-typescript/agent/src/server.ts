import crypto from 'crypto';
import express, { Request, Response } from 'express';
import { getAgentCard } from './agent-card';
import { EchoExecutor } from './executor';
import {
  JsonRpcRequest,
  JsonRpcResponse,
  SendMessageParams,
  SendMessageResponse,
} from './a2a-types';

const app = express();
const PORT = 5004;

// Middleware
app.use(express.json());

// CORS support
app.use((_req, res, next) => {
  res.header('Access-Control-Allow-Origin', '*');
  res.header('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
  res.header('Access-Control-Allow-Headers', 'Content-Type');
  next();
});
app.options('*', (_req, res) => {
  res.sendStatus(204);
});

// Agent configuration
const executor = new EchoExecutor();
const agentCard = getAgentCard(`http://localhost:${PORT}`);

// Health check endpoint
app.get('/health', (_req: Request, res: Response) => {
  res.json({ status: 'healthy', timestamp: new Date().toISOString() });
});

// Agent card endpoint
app.get('/.well-known/agent-card.json', (_req: Request, res: Response) => {
  res.json(agentCard);
});

// A2A JSON-RPC endpoint
app.post('/', (req: Request, res: Response) => {
  const rpcRequest = req.body as JsonRpcRequest;

  // Validate JSON-RPC structure
  if (rpcRequest.jsonrpc !== '2.0' || !rpcRequest.method || rpcRequest.id == null) {
    const errorResponse: JsonRpcResponse = {
      jsonrpc: '2.0',
      id: rpcRequest?.id ?? 0,
      error: {
        code: -32600,
        message: 'Invalid JSON-RPC request',
      },
    };
    res.json(errorResponse);
    return;
  }

  if (rpcRequest.method === 'SendMessage') {
    const params = rpcRequest.params as SendMessageParams;

    if (!params?.message) {
      const errorResponse: JsonRpcResponse = {
        jsonrpc: '2.0',
        id: rpcRequest.id,
        error: {
          code: -32602,
          message: 'Invalid params: message is required',
        },
      };
      res.json(errorResponse);
      return;
    }

    // Execute the echo
    const agentResponse = executor.execute(params.message);

    // Build the task response
    const taskId = crypto.randomUUID();
    const result: SendMessageResponse = {
      id: taskId,
      status: { state: 'completed' },
      artifacts: [
        {
          parts: agentResponse.parts,
        },
      ],
      history: [params.message, agentResponse],
    };

    const rpcResponse: JsonRpcResponse = {
      jsonrpc: '2.0',
      id: rpcRequest.id,
      result,
    };
    res.json(rpcResponse);
    return;
  }

  // Method not found
  const errorResponse: JsonRpcResponse = {
    jsonrpc: '2.0',
    id: rpcRequest.id,
    error: {
      code: -32601,
      message: `Method not found: ${rpcRequest.method}`,
    },
  };
  res.json(errorResponse);
});

// Start server
app.listen(PORT, () => {
  console.log(`A2A TypeScript Echo Agent listening on http://localhost:${PORT}`);
  console.log(`Agent card available at http://localhost:${PORT}/.well-known/agent-card.json`);
});
