import crypto from 'crypto';
import { Message, TextPart } from './a2a-types';

export class EchoExecutor {
  execute(userMessage: Message): Message {
    // Extract text from all parts that have a text field
    const incomingText = userMessage.parts
      .filter((part): part is TextPart => part.type === 'text')
      .map((part) => part.text)
      .join(' ');

    // Create an echo response
    return {
      role: 'ROLE_AGENT',
      messageId: crypto.randomUUID(),
      parts: [
        {
          type: 'text',
          text: `Echo (TypeScript): ${incomingText}`,
        },
      ],
    };
  }
}
