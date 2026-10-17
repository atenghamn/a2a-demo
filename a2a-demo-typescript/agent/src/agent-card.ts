import { AgentCard } from './a2a-types';

export function getAgentCard(baseUrl: string): AgentCard {
  return {
    name: 'Echo Agent (TypeScript)',
    description: 'A simple echo agent implemented in TypeScript',
    version: '1.0.0',
    url: baseUrl,
    skills: [
      {
        id: 'echo',
        name: 'Echo',
        description: 'Echoes back the user message',
        tags: ['echo', 'test'],
      },
    ],
    capabilities: {
      streaming: false,
      pushNotifications: false,
    },
    defaultInputModes: ['text/plain'],
    defaultOutputModes: ['text/plain'],
  };
}
