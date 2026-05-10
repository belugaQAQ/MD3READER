import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../services/ai/models/ai_models.dart';
import '../../../../data/models/provider_setting.dart';
import 'media_attachment_row.dart';
import 'text_input_row.dart';
import 'model_selector.dart';
import 'files_picker_panel.dart';

class ChatInput extends StatefulWidget {
  final String inputText;
  final ValueChanged<String> onTextChanged;
  final VoidCallback onSend;
  final VoidCallback onStop;
  final VoidCallback? onLongSend;
  final bool isLoading;
  final List<UIMessagePart> attachments;
  final void Function(UIMessagePart)? onAttachmentAdded;
  final void Function(int)? onAttachmentRemoved;
  final ProviderSetting? currentProvider;
  final ModelConfig? currentModel;
  final List<ModelConfig> availableModels;
  final void Function(ModelConfig)? onModelChanged;
  final bool enableWebSearch;
  final VoidCallback? onToggleWebSearch;
  final bool showReasoningButton;
  final VoidCallback? onToggleReasoning;
  final bool isEditing;
  final VoidCallback? onCancelEdit;
  final bool hasMcpServers;
  final VoidCallback? onOpenMcpPicker;

  const ChatInput({
    super.key,
    required this.inputText,
    required this.onTextChanged,
    required this.onSend,
    required this.onStop,
    this.onLongSend,
    this.isLoading = false,
    this.attachments = const [],
    this.onAttachmentAdded,
    this.onAttachmentRemoved,
    this.currentProvider,
    this.currentModel,
    this.availableModels = const [],
    this.onModelChanged,
    this.enableWebSearch = false,
    this.onToggleWebSearch,
    this.showReasoningButton = false,
    this.onToggleReasoning,
    this.isEditing = false,
    this.onCancelEdit,
    this.hasMcpServers = false,
    this.onOpenMcpPicker,
  });

  @override
  State<ChatInput> createState() => _ChatInputState();
}

class _ChatInputState extends State<ChatInput> {
  late final TextEditingController _textController;
  late final FocusNode _focusNode;
  bool _showFilesPanel = false;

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

  @override
  void didUpdateWidget(covariant ChatInput oldWidget) {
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

  void _handleSend() {
    if (widget.inputText.trim().isEmpty && widget.attachments.isEmpty) return;
    widget.onSend();
    _textController.clear();
  }

  void _handleLongSend() {
    if (widget.inputText.trim().isEmpty && widget.attachments.isEmpty) return;
    widget.onLongSend?.call();
    _textController.clear();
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
        _handleSend();
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  bool get _isEmpty => widget.inputText.trim().isEmpty && widget.attachments.isEmpty;

  void _toggleFilesPanel() {
    setState(() => _showFilesPanel = !_showFilesPanel);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildMainInput(theme),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            child: _showFilesPanel ? _buildFilesPanel(theme) : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildMainInput(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.attachments.isNotEmpty)
            MediaAttachmentRow(
              attachments: widget.attachments,
              onRemove: widget.onAttachmentRemoved,
            ),
          TextInputRow(
            controller: _textController,
            focusNode: _focusNode,
            onKey: _handleKey,
            isLoading: widget.isLoading,
            isEditing: widget.isEditing,
            onCancelEdit: widget.onCancelEdit,
          ),
          const SizedBox(height: 4),
          _buildBottomRow(theme),
        ],
      ),
    );
  }

  Widget _buildBottomRow(ThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ModelSelector(
                  currentModel: widget.currentModel,
                  availableModels: widget.availableModels,
                  onModelChanged: widget.onModelChanged,
                ),
                if (widget.onToggleWebSearch != null)
                  _SearchButton(
                    enabled: widget.enableWebSearch,
                    onPressed: widget.onToggleWebSearch!,
                  ),
                if (widget.showReasoningButton && widget.onToggleReasoning != null)
                  _ReasoningButton(
                    onPressed: widget.onToggleReasoning!,
                  ),
                if (widget.hasMcpServers && widget.onOpenMcpPicker != null)
                  _McpButton(
                    onPressed: widget.onOpenMcpPicker!,
                  ),
              ],
            ),
          ),
        ),
        _AddButton(
          isExpanded: _showFilesPanel,
          onPressed: _toggleFilesPanel,
        ),
        const SizedBox(width: 8),
        _SendStopButton(
          isLoading: widget.isLoading,
          isEmpty: _isEmpty,
          onSend: _handleSend,
          onLongSend: _handleLongSend,
          onStop: widget.onStop,
        ),
      ],
    );
  }

  Widget _buildFilesPanel(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
      ),
      child: FilesPickerPanel(
        onImagePicked: (url) => widget.onAttachmentAdded?.call(
          UIMessagePart.image(url: url),
        ),
        onVideoPicked: (url) => widget.onAttachmentAdded?.call(
          UIMessagePart.video(url: url),
        ),
        onAudioPicked: (url) => widget.onAttachmentAdded?.call(
          UIMessagePart.audio(url: url),
        ),
        onDocumentPicked: (fileName, mimeType, content) => widget.onAttachmentAdded?.call(
          UIMessagePart.document(
            fileName: fileName,
            mimeType: mimeType,
            content: content,
          ),
        ),
        onDismiss: () => setState(() => _showFilesPanel = false),
      ),
    );
  }
}

class _SearchButton extends StatelessWidget {
  final bool enabled;
  final VoidCallback onPressed;

  const _SearchButton({
    required this.enabled,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: enabled
                ? theme.colorScheme.primaryContainer.withValues(alpha: 0.5)
                : Colors.transparent,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.travel_explore,
            size: 18,
            color: enabled
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _ReasoningButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _ReasoningButton({
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.psychology_outlined,
            size: 18,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _McpButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _McpButton({
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.extension_outlined,
            size: 18,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  final bool isExpanded;
  final VoidCallback onPressed;

  const _AddButton({
    required this.isExpanded,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isExpanded
                ? theme.colorScheme.surfaceContainerHigh
                : Colors.transparent,
          ),
          child: Icon(
            isExpanded ? Icons.close : Icons.add,
            size: 20,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _SendStopButton extends StatelessWidget {
  final bool isLoading;
  final bool isEmpty;
  final VoidCallback onSend;
  final VoidCallback? onLongSend;
  final VoidCallback onStop;

  const _SendStopButton({
    required this.isLoading,
    required this.isEmpty,
    required this.onSend,
    this.onLongSend,
    required this.onStop,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color getBackgroundColor() {
      if (isLoading) return theme.colorScheme.errorContainer;
      if (isEmpty) return theme.colorScheme.surfaceContainerHigh;
      return theme.colorScheme.primary;
    }

    Color getIconColor() {
      if (isLoading) return theme.colorScheme.onErrorContainer;
      if (isEmpty) return theme.colorScheme.onSurface.withValues(alpha: 0.38);
      return theme.colorScheme.onPrimary;
    }

    return GestureDetector(
      onTap: isLoading ? onStop : (isEmpty ? null : onSend),
      onLongPress: isLoading || isEmpty ? null : onLongSend,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: getBackgroundColor(),
          shape: BoxShape.circle,
        ),
        child: Icon(
          isLoading ? Icons.stop : Icons.arrow_upward,
          size: 20,
          color: getIconColor(),
        ),
      ),
    );
  }
}
