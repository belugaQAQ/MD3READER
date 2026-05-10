import 'package:intl/intl.dart';

import '../../models/ai_models.dart' as models;
import '../transformer.dart';

class TimeReminderTransformer implements InputMessageTransformer {
  final bool enabled;

  TimeReminderTransformer({this.enabled = true});

  @override
  String get name => 'TimeReminderTransformer';

  @override
  int get priority => 100;

  @override
  bool get isEnabled => enabled;

  @override
  Future<List<models.UIMessage>> transform(
    List<models.UIMessage> messages,
    TransformerContext context,
  ) async {
    if (messages.isEmpty) return messages;

    final timeStr = DateFormat('yyyy-MM-dd HH:mm:ss').format(context.now);
    final timeInfo = '[Current time: $timeStr]';

    final result = <models.UIMessage>[];
    var timeAdded = false;

    for (final message in messages) {
      if (message.role == models.MessageRole.system && !timeAdded) {
        final newParts = <models.UIMessagePart>[];
        for (final part in message.parts) {
          if (part is models.TextPart) {
            newParts.add(models.UIMessagePart.text(
              content: '$timeInfo\n${part.content}',
            ));
          } else {
            newParts.add(part);
          }
        }
        result.add(message.copyWith(parts: newParts));
        timeAdded = true;
      } else {
        result.add(message);
      }
    }

    if (!timeAdded) {
      result.insert(
        0,
        models.UIMessage.systemText(
          'time_reminder_${context.now.millisecondsSinceEpoch}',
          timeInfo,
        ),
      );
    }

    return result;
  }
}
