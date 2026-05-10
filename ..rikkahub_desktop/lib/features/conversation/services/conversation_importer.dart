import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import '../../../data/models/conversation.dart';

enum ImportConflictStrategy { skip, replace, rename }

class ImportResult {
  final bool success;
  final String? conversationId;
  final String? message;
  final ImportConflictStrategy? strategyUsed;

  const ImportResult({
    required this.success,
    this.conversationId,
    this.message,
    this.strategyUsed,
  });
}

class ConversationImporter {
  ConversationImporter._();

  static Future<ImportResult> pickAndImport({
    required List<String> existingIds,
    required ImportConflictStrategy defaultStrategy,
    String? customSuffix,
  }) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
      dialogTitle: 'Import Conversation',
    );

    if (result == null || result.files.isEmpty) {
      return const ImportResult(
        success: false,
        message: 'No file selected',
      );
    }

    final file = File(result.files.single.path!);
    if (!await file.exists()) {
      return const ImportResult(
        success: false,
        message: 'File does not exist',
      );
    }

    final content = await file.readAsString();
    return importFromJson(
      jsonContent: content,
      existingIds: existingIds,
      defaultStrategy: defaultStrategy,
      customSuffix: customSuffix,
    );
  }

  static ImportResult importFromJson({
    required String jsonContent,
    required List<String> existingIds,
    required ImportConflictStrategy defaultStrategy,
    String? customSuffix,
  }) {
    try {
      final Map<String, dynamic> data = jsonDecode(jsonContent);

      if (!_validateFormat(data)) {
        return const ImportResult(
          success: false,
          message: 'Invalid file format. Expected RikkaHub export JSON.',
        );
      }

      final conversationData = data['conversation'] as Map<String, dynamic>;
      final nodesData = (data['messageNodes'] as List<dynamic>?)
          ?.cast<Map<String, dynamic>>() ??
          <Map<String, dynamic>>[];

      final importedConversation =
          Conversation.fromJson(conversationData);
      final importedNodes = nodesData
          .map((nodeData) => MessageNode.fromJson(nodeData))
          .toList();

      String? finalId = importedConversation.id;
      ImportConflictStrategy? usedStrategy;

      if (existingIds.contains(importedConversation.id)) {
        switch (defaultStrategy) {
          case ImportConflictStrategy.skip:
            return ImportResult(
              success: false,
              message:
                  'Conversation "${importedConversation.title}" already exists. Skipped.',
              strategyUsed: ImportConflictStrategy.skip,
            );

          case ImportConflictStrategy.replace:
            usedStrategy = ImportConflictStrategy.replace;
            break;

          case ImportConflictStrategy.rename:
            final suffix = customSuffix ?? '_imported';
            final baseId = importedConversation.id;
            var newId = '${baseId}$suffix';
            var counter = 1;
            while (existingIds.contains(newId)) {
              newId = '${baseId}${suffix}_$counter';
              counter++;
            }
            finalId = newId;
            usedStrategy = ImportConflictStrategy.rename;
            break;
        }
      }

      final resolvedConversation = finalId != importedConversation.id
          ? importedConversation.copyWith(id: finalId)
          : importedConversation;

      return _ImportResultWithData(
        success: true,
        conversationId: finalId,
        message: 'Successfully imported "${resolvedConversation.title}"',
        strategyUsed: usedStrategy,
        data: _ImportData(
          conversation: resolvedConversation,
          messageNodes: importedNodes,
        ),
      );
    } on FormatException catch (e) {
      return ImportResult(
        success: false,
        message: 'Invalid JSON format: ${e.message}',
      );
    } on TypeError catch (e) {
      return ImportResult(
        success: false,
        message: 'Data type error during import: $e',
      );
    } catch (e) {
      return ImportResult(
        success: false,
        message: 'Import failed: $e',
      );
    }
  }

  static bool _validateFormat(Map<String, dynamic> data) {
    if (data['version'] == null) return false;

    final conv = data['conversation'];
    if (conv is! Map<String, dynamic>) return false;
    if (conv['id'] is! String) return false;
    if (conv['title'] is! String) return false;
    if (conv['assistantId'] is! String) return false;

    final nodes = data['messageNodes'];
    if (nodes != null && nodes is! List) return false;

    return true;
  }
}

class _ImportData {
  final Conversation conversation;
  final List<MessageNode> messageNodes;

  const _ImportData({
    required this.conversation,
    required this.messageNodes,
  });
}

extension ImportResultX on ImportResult {
  _ImportData? get importedData {
    if (this is _ImportResultWithData) {
      return (this as _ImportResultWithData).data;
    }
    return null;
  }
}

class _ImportResultWithData extends ImportResult {
  final _ImportData data;

  const _ImportResultWithData({
    required super.success,
    super.conversationId,
    super.message,
    super.strategyUsed,
    required this.data,
  });
}
