import 'package:flutter/material.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../services/ai/models/ai_models.dart';
import '../markdown_renderer.dart';
import '../reasoning_widget.dart';
import '../tool_call_widget.dart';

class MessageContent extends StatelessWidget {
  final UIMessage message;
  final bool isLoading;
  final bool showAssistantBubble;
  final VoidCallback? onUserMessageClick;

  const MessageContent({
    super.key,
    required this.message,
    this.isLoading = false,
    this.showAssistantBubble = false,
    this.onUserMessageClick,
  });

  bool get isUser => message.role == MessageRole.user;
  bool get isAssistant => message.role == MessageRole.assistant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ...message.parts.map((part) => _buildPart(context, part, theme)),
        if (isLoading) ...[
          const SizedBox(height: 8),
          _buildTypingIndicator(theme),
        ],
      ],
    );
  }

  Widget _buildPart(BuildContext context, UIMessagePart part, ThemeData theme) {
    return part.when(
      text: (content) => _buildTextPart(context, content, theme),
      image: (url, base64, mimeType) => _buildImagePart(url, theme),
      video: (url) => _buildVideoPart(url, theme),
      audio: (url) => _buildAudioPart(url, theme),
      document: (fileName, mimeType, content, pageCount) =>
          _buildDocumentPart(fileName, mimeType, theme),
      reasoning: (text, signatures) => ReasoningWidget(reasoningText: text),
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

  Widget _buildTextPart(BuildContext context, String content, ThemeData theme) {
    final textWidget = MarkdownRenderer(data: content);

    if (isUser) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onUserMessageClick,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(12),
            ),
            child: textWidget,
          ),
        ),
      );
    }

    if (showAssistantBubble) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(12),
        ),
        child: textWidget,
      );
    }

    return textWidget;
  }

  Widget _buildImagePart(String url, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 300,
            maxHeight: 300,
          ),
          child: Image.network(
            url,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 200,
                height: 150,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Icon(
                    Icons.broken_image_outlined,
                    size: 48,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              );
            },
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                width: 200,
                height: 150,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildVideoPart(String url, ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: Material(
        color: theme.colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 72,
            height: 72,
            alignment: Alignment.center,
            child: Icon(
              Icons.videocam_outlined,
              size: 32,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAudioPart(String url, ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: Material(
        color: theme.colorScheme.secondaryContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.audiotrack_outlined,
                  size: 20,
                  color: theme.colorScheme.onSecondaryContainer,
                ),
                const SizedBox(width: 8),
                Text(
                  '音频',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: theme.colorScheme.onSecondaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDocumentPart(String fileName, String mimeType, ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: Material(
        color: theme.colorScheme.tertiaryContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _getDocumentIcon(mimeType),
                  size: 20,
                  color: theme.colorScheme.onTertiaryContainer,
                ),
                const SizedBox(width: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 200),
                  child: Text(
                    fileName,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: theme.colorScheme.onTertiaryContainer,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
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

  Widget _buildTypingIndicator(ThemeData theme) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 16,
          height: 16,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              theme.colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '正在思考...',
          style: AppTextStyles.bodySmall.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
