import 'package:flutter_test/flutter_test.dart';
import 'package:rikkahub_desktop/services/ai/transformers/transformer.dart';
import 'package:rikkahub_desktop/services/ai/transformers/input/time_reminder_transformer.dart';
import 'package:rikkahub_desktop/services/ai/transformers/input/placeholder_transformer.dart';
import 'package:rikkahub_desktop/services/ai/transformers/output/think_tag_transformer.dart';
import 'package:rikkahub_desktop/services/ai/models/ai_models.dart';

void main() {
  group('TransformerContext', () {
    test('should create context with default values', () {
      final context = TransformerContext(assistantId: 'assistant-1');

      expect(context.assistantId, 'assistant-1');
      expect(context.conversationId, isNull);
      expect(context.now, isNotNull);
      expect(context.extraData, isEmpty);
    });

    test('should create context with custom values', () {
      final customTime = DateTime(2024, 6, 15, 10, 30);
      final context = TransformerContext(
        assistantId: 'assistant-1',
        conversationId: 'conv-1',
        now: customTime,
        extraData: {'key': 'value'},
      );

      expect(context.assistantId, 'assistant-1');
      expect(context.conversationId, 'conv-1');
      expect(context.now, customTime);
      expect(context.extraData, {'key': 'value'});
    });
  });

  group('TimeReminderTransformer', () {
    test('should have correct name and priority', () {
      final transformer = TimeReminderTransformer();

      expect(transformer.name, 'TimeReminderTransformer');
      expect(transformer.priority, 100);
      expect(transformer.isEnabled, true);
    });

    test('should add time reminder to system message', () async {
      final transformer = TimeReminderTransformer();
      final messages = [
        UIMessage.systemText('sys-1', 'You are a helpful assistant.'),
        UIMessage.userText('user-1', 'Hello'),
      ];
      final context = TransformerContext(assistantId: 'assistant-1');

      final result = await transformer.transform(messages, context);

      expect(result.length, 2);
      expect(result[0].role, MessageRole.system);
      expect(result[0].parts.first, isA<TextPart>());
      final systemText = (result[0].parts.first as TextPart).content;
      expect(systemText, contains('[Current time:'));
      expect(systemText, contains('You are a helpful assistant.'));
    });
  });

  group('PlaceholderTransformer', () {
    test('should have correct name and priority', () {
      final transformer = PlaceholderTransformer();

      expect(transformer.name, 'PlaceholderTransformer');
      expect(transformer.priority, 80);
      expect(transformer.isEnabled, true);
    });

    test('should replace time placeholder', () async {
      final transformer = PlaceholderTransformer();
      final customTime = DateTime(2024, 6, 15, 10, 30, 45);
      final messages = [
        UIMessage.userText('user-1', 'Current time is {{time}}'),
      ];
      final context = TransformerContext(
        assistantId: 'assistant-1',
        now: customTime,
      );

      final result = await transformer.transform(messages, context);

      final text = (result[0].parts.first as TextPart).content;
      expect(text, contains('10:30:45'));
    });

    test('should replace date placeholder', () async {
      final transformer = PlaceholderTransformer();
      final customTime = DateTime(2024, 6, 15, 10, 30, 45);
      final messages = [
        UIMessage.userText('user-1', 'Today is {{date}}'),
      ];
      final context = TransformerContext(
        assistantId: 'assistant-1',
        now: customTime,
      );

      final result = await transformer.transform(messages, context);

      final text = (result[0].parts.first as TextPart).content;
      expect(text, contains('2024-06-15'));
    });

    test('should replace custom placeholders from extraData', () async {
      final transformer = PlaceholderTransformer();
      final messages = [
        UIMessage.userText('user-1', 'Hello {name}'),
      ];
      final context = TransformerContext(
        assistantId: 'assistant-1',
        extraData: {'name': 'Alice'},
      );

      final result = await transformer.transform(messages, context);

      expect(result.length, 1);
      final text = (result[0].parts.first as TextPart).content;
      expect(text, 'Hello Alice');
    });
  });

  group('ThinkTagTransformer', () {
    test('should have correct name and priority', () {
      final transformer = ThinkTagTransformer();

      expect(transformer.name, 'ThinkTagTransformer');
      expect(transformer.priority, 10);
      expect(transformer.isEnabled, true);
    });

    test('should extract thinking tags to reasoning part', () async {
      final transformer = ThinkTagTransformer();
      final thinkOpen = '\u003Cthink\u003E';
      final thinkClose = '\u003C/think\u003E';
      final message = UIMessage.assistantText(
        'msg-1',
        'Let me think...${thinkOpen}This is my reasoning.$thinkClose The answer is 42.',
      );
      final context = TransformerContext(assistantId: 'assistant-1');

      final result = await transformer.onGenerationFinish(message, context);

      expect(result.parts.length, 3);
      expect(result.parts[0], isA<TextPart>());
      expect(result.parts[1], isA<ReasoningPart>());
      expect(result.parts[2], isA<TextPart>());
      expect((result.parts[1] as ReasoningPart).text, contains('This is my reasoning'));
      expect((result.parts[2] as TextPart).content, contains('The answer is 42'));
    });

    test('should handle message without thinking tags', () async {
      final transformer = ThinkTagTransformer();
      final message = UIMessage.assistantText(
        'msg-1',
        'Just a regular response without thinking.',
      );
      final context = TransformerContext(assistantId: 'assistant-1');

      final result = await transformer.onGenerationFinish(message, context);

      expect(result.parts.length, 1);
      expect(result.parts.first, isA<TextPart>());
      expect((result.parts.first as TextPart).content, 'Just a regular response without thinking.');
    });

    test('should handle multiple thinking blocks', () async {
      final transformer = ThinkTagTransformer();
      final thinkOpen = '\u003Cthink\u003E';
      final thinkClose = '\u003C/think\u003E';
      final message = UIMessage.assistantText(
        'msg-1',
        '${thinkOpen}First thought.$thinkClose Some text. ${thinkOpen}More content.$thinkClose Final answer.',
      );
      final context = TransformerContext(assistantId: 'assistant-1');

      final result = await transformer.onGenerationFinish(message, context);

      expect(result.parts.length, greaterThanOrEqualTo(2));
    });
  });
}
