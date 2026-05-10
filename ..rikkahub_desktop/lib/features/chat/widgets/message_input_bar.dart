import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../services/ai/models/ai_models.dart';
import 'attachment_button.dart';
import 'send_button.dart';

class MessageInputBar extends StatefulWidget {
  final String inputText;
  final ValueChanged<String> onTextChanged;
  final VoidCallback onSend;
  final VoidCallback onStop;
  final bool isLoading;
  final List<UIMessagePart> attachments;
  final void Function(UIMessagePart)? onAttachmentAdded;
  final void Function(int)? onAttachmentRemoved;

  const MessageInputBar({
    super.key,
    required this.inputText,
    required this.onTextChanged,
    required this.onSend,
    required this.onStop,
    this.isLoading = false,
    this.attachments = const [],
    this.onAttachmentAdded,
    this.onAttachmentRemoved,
  });

  @override
  State<MessageInputBar> createState() => _MessageInputBarState();
}

class _MessageInputBarState extends State<MessageInputBar> {
  late final TextEditingController _textController;
  late final FocusNode _focusNode;
  static const int _maxLines = 5;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.inputText);
    _focusNode = FocusNode();
    _textController.addListener(_onControllerChanged);
  }

  void _onControllerChanged() {
    if (_textController.text != widget.inputText) {
      widget.onTextChanged(_textController.text);
    }
  }

  void _handleSubmitted(String text) {
    if (text.trim().isEmpty && widget.attachments.isEmpty) return;
    widget.onSend();
  }

  KeyEventResult _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    final isCtrlEnter =
        HardwareKeyboard.instance.isLogicalKeyPressed(
              LogicalKeyboardKey.controlLeft,
            ) ||
        HardwareKeyboard.instance.isLogicalKeyPressed(
          LogicalKeyboardKey.controlRight,
        );

    if (event.logicalKey == LogicalKeyboardKey.enter) {
      if (isCtrlEnter || !_textController.value.composing.isValid) {
        _handleSubmitted(_textController.text);
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  @override
  void didUpdateWidget(covariant MessageInputBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.inputText != widget.inputText &&
        _textController.text != widget.inputText) {
      _textController.text = widget.inputText;
    }
  }

  @override
  void dispose() {
    _textController.removeListener(_onControllerChanged);
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEmpty =
        widget.inputText.trim().isEmpty && widget.attachments.isEmpty;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.attachments.isNotEmpty)
              _buildAttachmentsPreview(theme),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AttachmentButton(
                  onPressed: widget.onAttachmentAdded != null
                      ? () => _pickFile()
                      : () {},
                  attachmentCount: widget.attachments.length,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    constraints: const BoxConstraints(maxHeight: 140),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: theme.colorScheme.outline.withValues(alpha: 0.3),
                      ),
                    ),
                    child: KeyboardListener(
                      focusNode: FocusNode(),
                      onKeyEvent: _handleKey,
                      child: TextField(
                        controller: _textController,
                        focusNode: _focusNode,
                        maxLines: _maxLines,
                        minLines: 1,
                        keyboardType: TextInputType.multiline,
                        textInputAction: TextInputAction.newline,
                        style: AppTextStyles.bodyLarge.copyWith(height: 1.5),
                        decoration: InputDecoration(
                          hintText: '输入消息... (Ctrl+Enter 发送)',
                          hintStyle: AppTextStyles.bodyMedium.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          isDense: true,
                        ),
                        onSubmitted: _handleSubmitted,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                if (widget.isLoading)
                  IconButton(
                    onPressed: widget.onStop,
                    icon: Icon(Icons.stop_rounded,
                        size: 22, color: theme.colorScheme.error),
                    tooltip: '停止生成',
                    style: IconButton.styleFrom(
                      backgroundColor: theme.colorScheme.errorContainer,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      minimumSize: const Size(40, 40),
                      maximumSize: const Size(40, 40),
                    ),
                  )
                else
                  SendButton(
                    onPressed: widget.onSend,
                    isLoading: false,
                    isEmpty: isEmpty,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttachmentsPreview(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: widget.attachments.length,
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final part = widget.attachments[index];
          return part.when(
            text: (content) => _buildAttachmentChip(
              theme,
              Icons.text_snippet,
              content.substring(0, content.length.clamp(0, 20)),
              index,
            ),
            image: (url, base64, mimeType) => _buildAttachmentChip(
              theme,
              Icons.image_outlined,
              '图片',
              index,
            ),
            video: (url) => _buildAttachmentChip(
              theme,
              Icons.videocam,
              '视频',
              index,
            ),
            audio: (url) => _buildAttachmentChip(
              theme,
              Icons.audiotrack,
              '音频',
              index,
            ),
            document: (fileName, mimeType, content, pageCount) =>
                _buildAttachmentChip(
              theme,
              Icons.insert_drive_file,
              fileName,
              index,
            ),
            reasoning: (text, signatures) => const SizedBox.shrink(),
            tool: (id, name, input, output, approvalState) =>
                const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  Widget _buildAttachmentChip(
    ThemeData theme,
    IconData icon,
    String label,
    int index,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: theme.colorScheme.primary),
          const SizedBox(width: 4),
          Flexible(
            child: Text(label,
                style: AppTextStyles.labelSmall.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
                overflow: TextOverflow.ellipsis),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: () => widget.onAttachmentRemoved?.call(index),
            child: Icon(Icons.close,
                size: 14, color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Future<void> _pickFile() async {}
}
