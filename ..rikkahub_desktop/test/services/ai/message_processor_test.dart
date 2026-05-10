import 'package:flutter_test/flutter_test.dart';
import 'package:rikkahub_desktop/services/ai/message_processor.dart';
import 'package:rikkahub_desktop/services/ai/models/ai_models.dart';
import 'package:rikkahub_desktop/services/ai/models/message_chunk.dart';

void main() {
  group('MessageProcessor', () {
    group('mergeChunks', () {
      test('should merge text chunks into complete message', () {
        final baseMessage = UIMessage.assistantText('test-id', '');
        final chunks = [
          const MessageChunk(delta: 'Hello'),
          const MessageChunk(delta: ' '),
          const MessageChunk(delta: 'World'),
          const MessageChunk(isFinished: true),
        ];

        final result = MessageProcessor.mergeChunks(baseMessage, chunks);

        expect(result.role, MessageRole.assistant);
        expect(result.parts.length, 1);
        expect(result.parts.first, isA<TextPart>());
        expect((result.parts.first as TextPart).content, 'Hello World');
        expect(result.finishedAt, isNotNull);
      });

      test('should merge reasoning chunks', () {
        final baseMessage = UIMessage.assistantText('test-id', '');
        final chunks = [
          const MessageChunk(reasoningDelta: 'Thinking...'),
          const MessageChunk(reasoningDelta: ' More thoughts'),
          const MessageChunk(delta: 'Final answer', isFinished: true),
        ];

        final result = MessageProcessor.mergeChunks(baseMessage, chunks);

        expect(result.parts.length, 2);
        expect(result.parts[0], isA<ReasoningPart>());
        expect(result.parts[1], isA<TextPart>());
        expect((result.parts[0] as ReasoningPart).text, 'Thinking... More thoughts');
        expect((result.parts[1] as TextPart).content, 'Final answer');
      });

      test('should accumulate token usage', () {
        final baseMessage = UIMessage.assistantText('test-id', '');
        final chunks = [
          const MessageChunk(
            delta: 'Hello',
            tokenUsage: TokenUsage(promptTokens: 10, completionTokens: 5),
          ),
          const MessageChunk(
            delta: ' World',
            tokenUsage: TokenUsage(completionTokens: 3),
            isFinished: true,
          ),
        ];

        final result = MessageProcessor.mergeChunks(baseMessage, chunks);

        expect(result.usage?.promptTokens, 10);
        expect(result.usage?.completionTokens, 8);
      });

      test('should handle empty chunks', () {
        final baseMessage = UIMessage.assistantText('test-id', 'Initial');
        final chunks = <MessageChunk>[];

        final result = MessageProcessor.mergeChunks(baseMessage, chunks);

        expect(result.parts.length, 1);
        expect((result.parts.first as TextPart).content, 'Initial');
      });
    });

    group('appendChunk', () {
      test('should append text to existing message', () {
        var message = UIMessage.assistantText('test-id', 'Hello');
        const chunk = MessageChunk(delta: ' World');

        final result = MessageProcessor.appendChunk(message, chunk);

        expect(result.parts.length, 1);
        expect((result.parts.first as TextPart).content, 'Hello World');
      });

      test('should append reasoning to existing message', () {
        var message = UIMessage.assistantText('test-id', '');
        const chunk1 = MessageChunk(reasoningDelta: 'Thinking');
        const chunk2 = MessageChunk(reasoningDelta: ' more');

        message = MessageProcessor.appendChunk(message, chunk1);
        message = MessageProcessor.appendChunk(message, chunk2);

        expect(message.parts.length, 2);
        expect(message.parts.last, isA<ReasoningPart>());
        expect((message.parts.last as ReasoningPart).text, 'Thinking more');
      });

      test('should update finishedAt when chunk is finished', () {
        var message = UIMessage.assistantText('test-id', 'Response');
        const chunk = MessageChunk(isFinished: true);

        final result = MessageProcessor.appendChunk(message, chunk);

        expect(result.finishedAt, isNotNull);
      });

      test('should handle tool call chunks', () {
        var message = UIMessage.assistantText('test-id', '');
        const chunk = MessageChunk(
          toolCallId: 'tool-1',
          toolCallName: 'search',
          toolCallInput: {'query': 'test'},
        );

        final result = MessageProcessor.appendChunk(message, chunk);

        expect(result.parts.length, 2);
        expect(result.parts[1], isA<ToolPart>());
        final toolPart = result.parts[1] as ToolPart;
        expect(toolPart.id, 'tool-1');
        expect(toolPart.name, 'search');
      });
    });

    group('convertToApiFormat', () {
      test('should convert message to API format', () {
        final message = UIMessage(
          id: 'test-id',
          role: MessageRole.user,
          parts: [
            UIMessagePart.text(content: 'Hello'),
            UIMessagePart.text(content: 'World'),
          ],
          createdAt: DateTime.now(),
        );

        final result = MessageProcessor.convertToApiFormat(message);

        expect(result['role'], 'user');
        expect(result['content'], 'Hello\nWorld');
        expect(result['parts'], isA<List>());
      });
    });
  });
}
