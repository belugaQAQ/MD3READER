import 'package:flutter/material.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../services/ai/models/ai_models.dart';

class MediaAttachmentRow extends StatelessWidget {
  final List<UIMessagePart> attachments;
  final void Function(int)? onRemove;

  const MediaAttachmentRow({
    super.key,
    required this.attachments,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    if (attachments.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: attachments.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final part = attachments[index];
          return _buildAttachmentChip(context, part, index);
        },
      ),
    );
  }

  Widget _buildAttachmentChip(BuildContext context, UIMessagePart part, int index) {
    return part.when(
      text: (content) => _AttachmentChip(
        icon: Icons.text_snippet,
        label: content.length > 20 ? '${content.substring(0, 20)}...' : content,
        onRemove: () => onRemove?.call(index),
      ),
      image: (url, base64, mimeType) => _ImageAttachmentChip(
        url: url,
        onRemove: () => onRemove?.call(index),
      ),
      video: (url) => _AttachmentChip(
        icon: Icons.videocam,
        label: '视频',
        onRemove: () => onRemove?.call(index),
      ),
      audio: (url) => _AttachmentChip(
        icon: Icons.audiotrack,
        label: '音频',
        onRemove: () => onRemove?.call(index),
      ),
      document: (fileName, mimeType, content, pageCount) => _AttachmentChip(
        icon: Icons.insert_drive_file,
        label: fileName,
        onRemove: () => onRemove?.call(index),
      ),
      reasoning: (text, signatures) => const SizedBox.shrink(),
      tool: (id, name, input, output, approvalState) => const SizedBox.shrink(),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onRemove;

  const _AttachmentChip({
    required this.icon,
    required this.label,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(width: 8),
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(width: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 40, maxWidth: 180),
            child: Text(
              label,
              style: AppTextStyles.bodyMedium,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: onRemove,
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.colorScheme.surfaceContainerHigh.withValues(alpha: 0.5),
              ),
              child: Icon(
                Icons.close,
                size: 16,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
    );
  }
}

class _ImageAttachmentChip extends StatelessWidget {
  final String url;
  final VoidCallback? onRemove;

  const _ImageAttachmentChip({
    required this.url,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(width: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              url,
              width: 34,
              height: 34,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.image, size: 18, color: theme.colorScheme.primary),
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Text('图片', style: AppTextStyles.bodyMedium),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: onRemove,
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.colorScheme.surfaceContainerHigh.withValues(alpha: 0.5),
              ),
              child: Icon(
                Icons.close,
                size: 16,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
    );
  }
}
