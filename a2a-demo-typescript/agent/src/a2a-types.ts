export interface TextPart {
  type: 'text';
  text: string;
}

export interface FilePart {
  type: 'file';
  file: {
    name?: string;
    mimeType?: string;
    bytes?: string;
    uri?: string;
  };
}

export type Part = TextPart | FilePart;

export interface Message {
  role: string;
  messageId: string;
  parts: Part[];
}

export interface AgentSkill {
  id: string;
  name: string;
  description: string;
  tags?: string[];
  examples?: string[];
}

export interface AgentCapabilities {
  streaming?: boolean;
  pushNotifications?: boolean;
}

export interface AgentCard {
  name: string;
  description: string;
  version: string;
  url: string;
  capabilities?: AgentCapabilities;
  skills?: AgentSkill[];
  defaultInputModes?: string[];
  defaultOutputModes?: string[];
}

export type TaskState = 'submitted' | 'working' | 'completed' | 'failed' | 'canceled';

export interface TaskStatusUpdate {
  state: TaskState;
  message?: Message;
}

export interface Artifact {
  name?: string;
  description?: string;
  parts: Part[];
}

export interface Task {
  id: string;
  status: TaskStatusUpdate;
  artifacts?: Artifact[];
  history?: Message[];
}

export interface JsonRpcRequest {
  jsonrpc: '2.0';
  id: string | number;
  method: string;
  params?: any;
}

export interface JsonRpcResponse {
  jsonrpc: '2.0';
  id: string | number;
  result?: any;
  error?: {
    code: number;
    message: string;
    data?: any;
  };
}

export interface SendMessageParams {
  message: Message;
}

export interface SendMessageResponse {
  id: string;
  status: TaskStatusUpdate;
  artifacts?: Artifact[];
  history?: Message[];
}
