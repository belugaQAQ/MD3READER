import 'package:intl/intl.dart';

import '../../models/ai_models.dart' as models;
import '../transformer.dart';

class PlaceholderTransformer implements InputMessageTransformer {
  final bool enabled;
  final Map<String, String Function(TransformerContext)> customPlaceholders;

  PlaceholderTransformer({
    this.enabled = true,
    this.customPlaceholders = const {},
  });

  @override
  String get name => 'PlaceholderTransformer';

  @override
  int get priority => 80;

  @override
  bool get isEnabled => enabled;

  @override
  Future<List<models.UIMessage>> transform(
    List<models.UIMessage> messages,
    TransformerContext context,
  ) async {
    return messages.map((msg) {
      final newParts = msg.parts.map((part) {
        if (part is models.TextPart) {
          return models.UIMessagePart.text(
            content: _replacePlaceholders(part.content, context),
          );
        }
        return part;
      }).toList();

      return msg.copyWith(parts: newParts);
    }).toList();
  }

  String _replacePlaceholders(String text, TransformerContext context) {
    var result = text;

    result = result.replaceAllMapped(
      RegExp(r'\{\{time\}\}'),
      (_) => DateFormat('HH:mm:ss').format(context.now),
    );

    result = result.replaceAllMapped(
      RegExp(r'\{\{date\}\}'),
      (_) => DateFormat('yyyy-MM-dd').format(context.now),
    );

    result = result.replaceAllMapped(
      RegExp(r'\{\{datetime\}\}'),
      (_) => DateFormat('yyyy-MM-dd HH:mm:ss').format(context.now),
    );

    result = result.replaceAllMapped(
      RegExp(r'\{\{user_name\}\}'),
      (_) => context.extraData['user_name'] as String? ?? 'User',
    );

    for (final entry in customPlaceholders.entries) {
      final placeholder = '{{${entry.key}}}';
      if (result.contains(placeholder)) {
        result = result.replaceAll(placeholder, entry.value(context));
      }
    }

    for (final entry in context.extraData.entries) {
      final key = entry.key;
      if (_isBuiltInPlaceholder(key)) continue;

      final placeholder = '{$key}';
      if (result.contains(placeholder)) {
        final value = entry.value;
        result = result.replaceAll(placeholder, value?.toString() ?? '');
      }
    }

    return result;
  }

  bool _isBuiltInPlaceholder(String key) {
    const builtIn = {'time', 'date', 'datetime', 'user_name'};
    return builtIn.contains(key);
  }
}
