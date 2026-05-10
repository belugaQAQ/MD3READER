import 'package:flutter/material.dart';
import '../../../../core/theme/text_styles.dart';

class FilesPickerPanel extends StatelessWidget {
  final void Function(String url)? onImagePicked;
  final void Function(String url)? onVideoPicked;
  final void Function(String url)? onAudioPicked;
  final void Function(String fileName, String mimeType, String content)? onDocumentPicked;
  final VoidCallback? onDismiss;
  final bool showVideoAndAudio;

  const FilesPickerPanel({
    super.key,
    this.onImagePicked,
    this.onVideoPicked,
    this.onAudioPicked,
    this.onDocumentPicked,
    this.onDismiss,
    this.showVideoAndAudio = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _BigIconTextButton(
                icon: Icons.camera_alt_outlined,
                label: '拍照',
                onTap: () {
                  onDismiss?.call();
                  _showNotImplemented(context, '拍照功能');
                },
              ),
              _BigIconTextButton(
                icon: Icons.image_outlined,
                label: '图片',
                onTap: () {
                  onDismiss?.call();
                  onImagePicked?.call('https://example.com/image.jpg');
                },
              ),
              if (showVideoAndAudio)
                _BigIconTextButton(
                  icon: Icons.videocam_outlined,
                  label: '视频',
                  onTap: () {
                    onDismiss?.call();
                    onVideoPicked?.call('https://example.com/video.mp4');
                  },
                ),
              if (showVideoAndAudio)
                _BigIconTextButton(
                  icon: Icons.audiotrack_outlined,
                  label: '音频',
                  onTap: () {
                    onDismiss?.call();
                    onAudioPicked?.call('https://example.com/audio.mp3');
                  },
                ),
              _BigIconTextButton(
                icon: Icons.insert_drive_file_outlined,
                label: '文件',
                onTap: () {
                  onDismiss?.call();
                  onDocumentPicked?.call('document.txt', 'text/plain', '文件内容');
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1),
          const SizedBox(height: 8),
          _buildListItem(
            context,
            icon: Icons.extension_outlined,
            title: '扩展',
            subtitle: '快捷消息、提示词注入、技能',
            onTap: () {
              onDismiss?.call();
              _showNotImplemented(context, '扩展配置');
            },
          ),
          _buildListItem(
            context,
            icon: Icons.compress_outlined,
            title: '压缩历史',
            subtitle: '压缩对话历史以节省上下文',
            onTap: () {
              onDismiss?.call();
              _showNotImplemented(context, '压缩历史');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildListItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.onSurfaceVariant),
      title: Text(title, style: AppTextStyles.bodyMedium),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: AppTextStyles.bodySmall.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            )
          : null,
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
    );
  }

  void _showNotImplemented(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature开发中...'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

class _BigIconTextButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _BigIconTextButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 24,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}
