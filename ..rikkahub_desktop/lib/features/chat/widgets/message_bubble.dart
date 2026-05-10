import 'package:flutter/material.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../services/ai/models/ai_models.dart';
import 'markdown_renderer.dart';
import 'reasoning_widget.dart';
import 'tool_call_widget.dart';

class MessageBubble extends StatelessWidget {
  final UIMessage message;

  const MessageBubble({super.key, required this.message});

  bool get isUser => message.role == MessageRole.user;
  bool get isAssistant => message.role == MessageRole.assistant;
  bool get isSystem => message.role == MessageRole.system;
  bool get isTool => message.role == MessageRole.tool;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        margin: EdgeInsets.only(
          left: isUser ? 48 : 16,
          right: isUser ? 16 : 48,
          bottom: 8,
          top: 4,
        ),
        child: _buildContent(context),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    if (isSystem) {
      return _buildSystemMessage(context);
    }
    return Material(
      elevation: 0,
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          color: _getBackgroundColor(context),
          borderRadius: BorderRadiusDirectional.only(
            topStart: const Radius.circular(16),
            topEnd: const Radius.circular(16),
            bottomStart: Radius.circular(isUser ? 16 : 4),
            bottomEnd: Radius.circular(isUser ? 4 : 16),
          ),
        ),
        child: Column(
          crossAxisAlignment:
              isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ...message.parts.map((part) => _buildPart(context, part)),
          ],
        ),
      ),
    );
  }

  Widget _buildSystemMessage(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          _extractText(message),
          style: AppTextStyles.labelMedium.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildPart(BuildContext context, UIMessagePart part) {
    return part.when(
      text: (content) => _buildTextPart(context, content),
      image: (url, base64, mimeType) =>
          _buildImagePart(context, url, base64),
      video: (url) =>
          _buildMediaCard(context, Icons.videocam, '视频', url),
      audio: (url) =>
          _buildMediaCard(context, Icons.audiotrack, '音频', url),
      document: (fileName, mimeType, content, pageCount) =>
          _buildDocumentPart(context, fileName, mimeType, pageCount),
      reasoning: (text, signatures) =>
          ReasoningWidget(reasoningText: text),
      tool: (id, name, input, output, approvalState) => ToolCallWidget(
        toolPart: ToolPart(
          id: id,
          name: name,
          input: input,
          output: output,
          approvalState: approvalState,
        ),
      ),
    );
  }

  Widget _buildTextPart(BuildContext context, String content) {
    if (isUser) {
      return SelectableText(
        content,
        style: AppTextStyles.bodyLarge.copyWith(
          color: Theme.of(context).colorScheme.onPrimary,
          height: 1.5,
        ),
      );
    }
    return MarkdownRenderer(data: content);
  }

  Widget _buildImagePart(BuildContext context, String url, String? base64) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: base64 != null && base64.isNotEmpty
            ? Image.network(url, fit: BoxFit.cover, width: double.infinity)
            : Image.network(url, fit: BoxFit.cover, width: double.infinity),
      ),
    );
  }

  Widget _buildDocumentPart(
    BuildContext context,
    String fileName,
    String mimeType,
    int? pageCount,
  ) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_getDocumentIcon(mimeType), size: 32,
              color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(fileName,
                    style: AppTextStyles.titleSmall,
                    overflow: TextOverflow.ellipsis),
                if (pageCount != null)
                  Text('$pageCount 页',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMediaCard(
    BuildContext context,
    IconData icon,
    String label,
    String url,
  ) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 32, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTextStyles.titleSmall),
              Text(url,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  overflow: TextOverflow.ellipsis),
            ],
          ),
        ],
      ),
    );
  }

  Color _getBackgroundColor(BuildContext context) {
    if (isUser) {
      return Theme.of(context).colorScheme.primary;
    }
    if (isSystem) {
      return Theme.of(context).colorScheme.surfaceContainerHigh;
    }
    return Theme.of(context).colorScheme.surfaceContainerLow;
  }

  IconData _getDocumentIcon(String mimeType) {
    if (mimeType.contains('pdf')) return Icons.picture_as_pdf;
    if (mimeType.contains('word') || mimeType.contains('document')) {
      return Icons.description;
    }
    if (mimeType.contains('sheet') || mimeType.contains('excel')) {
      return Icons.table_chart;
    }
    if (mimeType.contains('presentation') || mimeType.contains('powerpoint')) {
      return Icons.slideshow;
    }
    return Icons.insert_drive_file;
  }

  String _extractText(UIMessage msg) {
    final buffer = StringBuffer();
    for (final part in msg.parts) {
      if (part is TextPart) {
        if (buffer.isNotEmpty) buffer.write('\n');
        buffer.write(part.content);
      }
    }
    return buffer.toString();
  }
}
