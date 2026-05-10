import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:file_picker/file_picker.dart';
import '../../../data/models/conversation.dart';
import '../../../services/ai/models/ai_models.dart';

class ConversationExporter {
  ConversationExporter._();

  static String exportToJson(Conversation conversation, List<MessageNode> nodes) {
    final data = {
      'version': '1.0',
      'exportedAt': DateTime.now().toIso8601String(),
      'conversation': conversation.toJson(),
      'messageNodes': nodes.map((n) => n.toJson()).toList(),
    };
    const JsonEncoder encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(data);
  }

  static String exportToMarkdown(Conversation conversation, List<MessageNode> nodes) {
    final buffer = StringBuffer();
    buffer.writeln('# ${conversation.title}');
    buffer.writeln();
    buffer.writeln('> Exported: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now())}');
    buffer.writeln('> Assistant ID: ${conversation.assistantId}');
    buffer.writeln('> Created: ${_formatDate(conversation.createdAt)}');
    buffer.writeln('> Updated: ${_formatDate(conversation.updatedAt)}');
    if (conversation.isPinned) {
      buffer.writeln('> **Pinned**');
    }
    buffer.writeln();
    buffer.writeln('---');
    buffer.writeln();

    for (var i = 0; i < nodes.length; i++) {
      final node = nodes[i];
      final selectedMsg = node.messages.isNotEmpty
          ? node.messages[node.selectIndex.clamp(0, node.messages.length - 1)]
          : null;

      if (selectedMsg == null) continue;

      buffer.writeln('## Message ${i + 1}');
      buffer.writeln();

      final roleLabel = switch (selectedMsg.role) {
        MessageRole.user => 'User',
        MessageRole.assistant => 'Assistant',
        MessageRole.system => 'System',
        _ => 'Tool',
      };

      buffer.writeln('**$roleLabel**');
      if (selectedMsg.modelId != null) {
        buffer.writeln(' (Model: ${selectedMsg.modelId})');
      }
      if (selectedMsg.createdAt != null) {
        buffer.writeln(' - ${_formatDate(selectedMsg.createdAt)}');
      }
      buffer.writeln();
      if (selectedMsg.usage?.promptTokens != null || selectedMsg.usage?.completionTokens != null) {
        final tokens = <String>[];
        if (selectedMsg.usage?.promptTokens != null) {
          tokens.add('In: ${selectedMsg.usage!.promptTokens}');
        }
        if (selectedMsg.usage?.completionTokens != null) {
          tokens.add('Out: ${selectedMsg.usage!.completionTokens}');
        }
        buffer.writeln('*${tokens.join(' | ')}*');
        buffer.writeln();
      }

      buffer.writeln(_formatContentParts(selectedMsg.parts));
      buffer.writeln();

      if (node.messages.length > 1) {
        buffer.writeln('*Branch ${node.selectIndex + 1} of ${node.messages.length}*');
        buffer.writeln();
      }

      buffer.writeln('---');
      buffer.writeln();
    }

    return buffer.toString();
  }

  static String exportToText(Conversation conversation, List<MessageNode> nodes) {
    final buffer = StringBuffer();
    buffer.writeln('${conversation.title}');
    buffer.writeln('${'=' * conversation.title.runes.length}');
    buffer.writeln();
    buffer.writeln('Exported: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now())}');
    buffer.writeln('Assistant ID: ${conversation.assistantId}');
    buffer.writeln('Created: ${_formatDate(conversation.createdAt)}');
    buffer.writeln('Updated: ${_formatDate(conversation.updatedAt)}');
    if (conversation.isPinned) {
      buffer.writeln('[PINNED]');
    }
    buffer.writeln();
    buffer.writeln('-' * 40);
    buffer.writeln();

    for (var i = 0; i < nodes.length; i++) {
      final node = nodes[i];
      final selectedMsg = node.messages.isNotEmpty
          ? node.messages[node.selectIndex.clamp(0, node.messages.length - 1)]
          : null;

      if (selectedMsg == null) continue;

      buffer.writeln('[Message ${i + 1}]');

      final roleLabel = switch (selectedMsg.role) {
        MessageRole.user => 'USER',
        MessageRole.assistant => 'ASSISTANT',
        MessageRole.system => 'SYSTEM',
        _ => 'TOOL',
      };

      buffer.writeln('[$roleLabel]');
      if (selectedMsg.createdAt != null) {
        buffer.writeln(_formatDate(selectedMsg.createdAt));
      }
      buffer.writeln();

      buffer.writeln(_formatContentPartsPlain(selectedMsg.parts));
      buffer.writeln();

      if (node.messages.length > 1) {
        buffer.writeln('(Branch ${node.selectIndex + 1} of ${node.messages.length})');
        buffer.writeln();
      }

      buffer.writeln('-' * 40);
      buffer.writeln();
    }

    return buffer.toString();
  }

  static Future<String> saveToFile(String content, String format) async {
    String? selectedDir;
    if (!kIsWeb) {
      selectedDir = await FilePicker.platform.getDirectoryPath(
        dialogTitle: 'Select save location',
      );
      if (selectedDir == null) return '';
    } else {
      return content;
    }

    final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final fileName = 'rikkahub_export_$timestamp.$format';
    final filePath = p.join(selectedDir, fileName);

    final file = File(filePath);
    await file.writeAsString(content, encoding: utf8);

    return filePath;
  }

  static String? _formatDate(DateTime? date) {
    if (date == null) return null;
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(date);
  }

  static String _formatContentParts(List<UIMessagePart> parts) {
    final lines = <String>[];
    for (final part in parts) {
      switch (part) {
        case TextPart(:final content):
          lines.add(content);
        case ImagePart(:final url):
          lines.add('[Image: $url]');
        case DocumentPart(:final fileName):
          lines.add('[Document: $fileName]');
        case VideoPart(:final url):
          lines.add('[Video: $url]');
        case AudioPart(:final url):
          lines.add('[Audio: $url]');
        case ReasoningPart(:final text):
          lines.add('> $text');
        case ToolPart(:final name, :final input):
          lines.add('**Tool Call:** `$name(${jsonEncode(input)})`');
      }
    }
    return lines.join('\n');
  }

  static String _formatContentPartsPlain(List<UIMessagePart> parts) {
    final lines = <String>[];
    for (final part in parts) {
      switch (part) {
        case TextPart(:final content):
          lines.add(content);
        case ImagePart(:final url):
          lines.add('[Image: $url]');
        case DocumentPart(:final fileName):
          lines.add('[Document: $fileName]');
        case VideoPart(:final url):
          lines.add('[Video: $url]');
        case AudioPart(:final url):
          lines.add('[Audio: $url]');
        case ReasoningPart(:final text):
          lines.add('[Reasoning] $text');
        case ToolPart(:final name, :final input):
          lines.add('[Tool Call] $name($input)');
      }
    }
    return lines.join('\n');
  }
}
