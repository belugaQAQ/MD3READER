import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/router/route_names.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/conversation.dart';
import '../../../data/repositories/conversation_repository.dart' show conversationRepositoryProvider;
import '../../../data/repositories/message_node_repository.dart';
import '../../../services/ai/models/ai_models.dart';
import '../providers/conversation_provider.dart';
import '../widgets/export_dialog.dart';
import '../widgets/message_branch_selector.dart';

class ConversationDetailPage extends ConsumerStatefulWidget {
  final String conversationId;

  const ConversationDetailPage({
    super.key,
    required this.conversationId,
  });

  @override
  ConsumerState<ConversationDetailPage> createState() => _ConversationDetailPageState();
}

class _ConversationDetailPageState extends ConsumerState<ConversationDetailPage> {
  Conversation? _conversation;
  List<MessageNode> _messageNodes = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadConversation();
  }

  Future<void> _loadConversation() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final convRepo = ref.read(conversationRepositoryProvider);
      final nodeRepo = ref.read(messageNodeRepositoryProvider);

      if (widget.conversationId == 'new') {
        setState(() {
          _conversation = null;
          _messageNodes = [];
          _isLoading = false;
        });
        return;
      }

      final conv = await convRepo.getConversationById(widget.conversationId);
      List<MessageNode> nodes = [];
      if (conv != null) {
        nodes = await nodeRepo.getMessageNodesByConversationId(widget.conversationId);
      }

      if (mounted) {
        setState(() {
          _conversation = conv;
          _messageNodes = nodes;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _onBranchChanged(int nodeIndex, int newSelectIndex) async {
    try {
      await ref.read(messageNodeRepositoryProvider).updateSelectIndex(
            _messageNodes[nodeIndex].id,
            newSelectIndex,
          );
      await _loadConversation();
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (_isLoading) {
      return Scaffold(
        appBar: _buildAppBar(colorScheme),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_error != null || _conversation == null) {
      return Scaffold(
        appBar: _buildAppBar(colorScheme),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 48, color: colorScheme.error),
              const SizedBox(height: 16),
              Text(
                _error ?? 'Conversation not found',
                style: theme.textTheme.titleMedium?.copyWith(color: colorScheme.error),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => context.go(AppRoutes.chat),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back to Conversations'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: _buildAppBar(colorScheme),
      body: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                _buildConversationHeader(theme, colorScheme),
                const Divider(height: 1),
                Expanded(child: _buildMessageList(theme, colorScheme)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(ColorScheme colorScheme) {
    return AppBar(
      title: Text(_conversation?.title ?? 'New Chat'),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => context.go(AppRoutes.chat),
      ),
      actions: [
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert),
          tooltip: 'More options',
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          onSelected: (value) => _handleMenuAction(value),
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'export',
              height: 40,
              child: Row(
                children: [
                  Icon(Icons.file_download_outlined, size: 18),
                  SizedBox(width: 12),
                  Text('Export'),
                ],
              ),
            ),
            if (_conversation != null) ...[
              const PopupMenuItem(
                value: 'pin',
                height: 40,
                child: Row(
                  children: [
                    Icon(Icons.push_pin, size: 18),
                    SizedBox(width: 12),
                    Text('Toggle Pin'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'delete',
                height: 40,
                child: Row(
                  children: [
                    Icon(Icons.delete_outline, size: 18, color: Colors.red),
                    SizedBox(width: 12),
                    Text('Delete', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  void _handleMenuAction(String action) async {
    switch (action) {
      case 'export':
        if (_conversation != null && mounted) {
          await ExportDialog.show(
            context,
            conversation: _conversation!,
            messageNodes: _messageNodes,
          );
        }
        break;
      case 'pin':
        if (_conversation != null) {
          await ref.read(conversationListProvider.notifier).togglePin(_conversation!.id);
          await _loadConversation();
        }
        break;
      case 'delete':
        if (_conversation != null) {
          final confirmed = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Delete Conversation'),
              content: Text('Are you sure you want to delete "${_conversation!.title}"?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Delete'),
                ),
              ],
            ),
          );

          if (confirmed == true) {
            await ref.read(conversationListProvider.notifier).deleteConversation(_conversation!.id);
            if (mounted) context.go(AppRoutes.chat);
          }
        }
        break;
    }
  }

  Widget _buildConversationHeader(ThemeData theme, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
      ),
      child: Row(
        children: [
          if (_conversation != null) ...[
            Icon(Icons.assistant, size: 18, color: colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Assistant: ${_conversation!.assistantId}',
              style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(width: 16),
            Icon(Icons.access_time, size: 16, color: colorScheme.onSurfaceVariant),
            const SizedBox(width: 4),
            Text(
              Formatters.formatDateTime(_conversation!.updatedAt ?? DateTime.now()),
              style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
            if (_conversation!.isPinned) ...[
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.push_pin, size: 12, color: colorScheme.primary),
                    const SizedBox(width: 4),
                    Text(
                      'Pinned',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: colorScheme.primary),
                    ),
                  ],
                ),
              ),
            ],
          ] else ...[
            Icon(Icons.info_outline, size: 16, color: colorScheme.onSurfaceVariant),
            const SizedBox(width: 8),
            Text(
              'New conversation - start chatting to create messages',
              style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
          const Spacer(),
          Text(
            '${_messageNodes.length} messages',
            style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageList(ThemeData theme, ColorScheme colorScheme) {
    if (_messageNodes.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.forum_outlined, size: 64, color: colorScheme.onSurfaceVariant.withOpacity(0.3)),
            const SizedBox(height: 16),
            Text(
              'No messages yet',
              style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Send a message to start the conversation',
              style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      itemCount: _messageNodes.length * 2,
      itemBuilder: (context, index) {
        final nodeIndex = index ~/ 2;
        if (index.isOdd) {
          return const Divider(height: 1);
        }

        final node = _messageNodes[nodeIndex];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: _buildMessageNode(node, nodeIndex, theme, colorScheme),
        );
      },
    );
  }

  Widget _buildMessageNode(MessageNode node, int nodeIndex, ThemeData theme, ColorScheme colorScheme) {
    if (node.messages.isEmpty) {
      return Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.2))),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text('(Empty message)', style: theme.textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic, color: colorScheme.onSurfaceVariant)),
        ),
      );
    }

    final selectedMsg = node.messages[node.selectIndex.clamp(0, node.messages.length - 1)];
    final roleColor = switch (selectedMsg.role) {
      MessageRole.user => colorScheme.primary,
      MessageRole.assistant => colorScheme.secondary,
      MessageRole.system => colorScheme.tertiary,
      MessageRole.tool => colorScheme.outline,
    };

    final roleLabel = switch (selectedMsg.role) {
      MessageRole.user => 'User',
      MessageRole.assistant => 'Assistant',
      MessageRole.system => 'System',
      MessageRole.tool => 'Tool',
    };

    final roleIcon = switch (selectedMsg.role) {
      MessageRole.user => Icons.person_outline,
      MessageRole.assistant => Icons.smart_toy_outlined,
      MessageRole.system => Icons.settings_outlined,
      MessageRole.tool => Icons.build_outlined,
    };

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.15))),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: roleColor.withOpacity(0.08),
            ),
            child: Row(
              children: [
                Icon(roleIcon, size: 18, color: roleColor),
                const SizedBox(width: 8),
                Text(roleLabel, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600, color: roleColor)),
                const Spacer(),
                if (selectedMsg.modelId != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(6)),
                    child: Text(selectedMsg.modelId!, style: theme.textTheme.labelSmall),
                  ),
                if (selectedMsg.createdAt != null) ...[
                  const SizedBox(width: 8),
                  Text(Formatters.formatTime(selectedMsg.createdAt!), style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMessageContent(selectedMsg, theme, colorScheme),
                if ((selectedMsg.usage?.promptTokens != null || selectedMsg.usage?.completionTokens != null)) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      if (selectedMsg.usage?.promptTokens != null)
                        _buildTokenBadge('In', selectedMsg.usage!.promptTokens!, colorScheme),
                      if (selectedMsg.usage?.promptTokens != null && selectedMsg.usage?.completionTokens != null)
                        const SizedBox(width: 8),
                      if (selectedMsg.usage?.completionTokens != null)
                        _buildTokenBadge('Out', selectedMsg.usage!.completionTokens!, colorScheme),
                      const Spacer(),
                      if (node.messages.length > 1)
                        MessageBranchSelector(
                          node: node,
                          onBranchChanged: (newIndex) => _onBranchChanged(nodeIndex, newIndex),
                        ),
                    ],
                  ),
                ] else if (node.messages.length > 1)
                  Align(
                    alignment: Alignment.centerRight,
                    child: MessageBranchSelector(
                      node: node,
                      onBranchChanged: (newIndex) => _onBranchChanged(nodeIndex, newIndex),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageContent(UIMessage msg, ThemeData theme, ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: msg.parts.map((part) => _buildContentPart(part, theme, colorScheme)).toList(),
    );
  }

  Widget _buildContentPart(UIMessagePart part, ThemeData theme, ColorScheme colorScheme) {
    return switch (part) {
      TextPart(:final content) => SelectableText(content, style: theme.textTheme.bodyLarge),
      ImagePart(:final url) => Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(url, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.broken_image))),
          ),
        ),
      DocumentPart(:final fileName) => Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(color: colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(8)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.description_outlined, size: 18, color: colorScheme.primary),
                const SizedBox(width: 10),
                Flexible(child: Text(fileName, style: theme.textTheme.bodyMedium)),
              ],
            ),
          ),
        ),
      VideoPart(:final url) => Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(color: colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(8)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.video_file_outlined, size: 18, color: colorScheme.primary),
                const SizedBox(width: 10),
                Flexible(child: Text(url, style: theme.textTheme.bodyMedium)),
              ],
            ),
          ),
        ),
      AudioPart(:final url) => Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(color: colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(8)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.audio_file_outlined, size: 18, color: colorScheme.primary),
                const SizedBox(width: 10),
                Flexible(child: Text(url, style: theme.textTheme.bodyMedium)),
              ],
            ),
          ),
        ),
      ReasoningPart(:final text) => Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: colorScheme.tertiaryContainer.withOpacity(0.4), border: Border(left: BorderSide(color: colorScheme.tertiary, width: 3)), borderRadius: const BorderRadius.only(topRight: Radius.circular(8), bottomRight: Radius.circular(8))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.psychology_alt, size: 14, color: colorScheme.tertiary),
                    const SizedBox(width: 6),
                    Text('Reasoning', style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600, color: colorScheme.tertiary)),
                  ],
                ),
                const SizedBox(height: 6),
                SelectableText(text, style: theme.textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic)),
              ],
            ),
          ),
        ),
      ToolPart(:final name, :final input, :final output) when output == null => Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: colorScheme.secondaryContainer.withOpacity(0.3), borderRadius: BorderRadius.circular(8)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.build_circle_outlined, size: 14, color: colorScheme.secondary),
                    const SizedBox(width: 6),
                    Text('Tool Call: $name', style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600, color: colorScheme.secondary)),
                  ],
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: colorScheme.surface, borderRadius: BorderRadius.circular(6)),
                  child: SelectableText(_formatMap(input), style: theme.textTheme.bodySmall?.copyWith(fontFamily: 'monospace', fontSize: 12)),
                ),
              ],
            ),
          ),
        ),
      ToolPart(:final name, :final output) => Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(8)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.check_circle_outline, size: 14, color: colorScheme.tertiary),
                    const SizedBox(width: 6),
                    Text('Tool Result: $name', style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600, color: colorScheme.tertiary)),
                  ],
                ),
                const SizedBox(height: 6),
                SelectableText(output ?? '', style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ),
    };
  }

  Widget _buildTokenBadge(String label, int count, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(6)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$label: ', style: TextStyle(fontSize: 11, color: colorScheme.onSurfaceVariant)),
          Text(Formatters.formatTokenCount(count), style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: colorScheme.onSurface)),
        ],
      ),
    );
  }

  String _formatMap(Map<String, dynamic> map) {
    final buffer = StringBuffer();
    buffer.writeln('{');
    final entries = map.entries.toList();
    for (var i = 0; i < entries.length; i++) {
      final e = entries[i];
      buffer.write('  "${e.key}": ${e.value}');
      if (i < entries.length - 1) buffer.writeln(',');
    }
    buffer.writeln();
    buffer.write('}');
    return buffer.toString();
  }
}
