import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../data/providers/current_assistant_provider.dart';

class ChatSidebar extends ConsumerStatefulWidget {
  final String? selectedConversationId;
  final void Function(String id)? onConversationSelected;
  final void Function()? onNewChat;
  
  const ChatSidebar({
    super.key,
    this.selectedConversationId,
    this.onConversationSelected,
    this.onNewChat,
  });

  @override
  ConsumerState<ChatSidebar> createState() => _ChatSidebarState();
}

class _ChatSidebarState extends ConsumerState<ChatSidebar> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(currentAssistantProvider.notifier).initialize();
    });
  }
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Column(
        children: [
          _buildUserHeader(context),
          const SizedBox(height: 8),
          _buildSearchBar(context),
          const SizedBox(height: 8),
          _buildChatList(context),
          _buildAssistantPicker(context),
          _buildBottomActions(context),
        ],
      ),
    );
  }
  
  Widget _buildUserHeader(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: colorScheme.primaryContainer,
            child: Icon(
              Icons.person,
              color: colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '用户',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.edit,
                      size: 14,
                      color: colorScheme.outline,
                    ),
                  ],
                ),
                Text(
                  _getGreeting(),
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.outline,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 6) return '夜深了，注意休息 🌙';
    if (hour < 12) return '早上好，新的一天开始了 ☀️';
    if (hour < 18) return '下午好，继续加油 💪';
    return '晚上好，放松一下吧 🌆';
  }
  
  Widget _buildSearchBar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: '搜索聊天...',
          prefixIcon: const Icon(Icons.search, size: 20),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, size: 20),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                )
              : null,
          filled: true,
          fillColor: colorScheme.surfaceContainerHighest,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }
  
  Widget _buildChatList(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '聊天历史',
                  style: textTheme.labelLarge?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add, size: 20),
                  onPressed: widget.onNewChat,
                  tooltip: '新对话',
                  style: IconButton.styleFrom(
                    minimumSize: const Size(32, 32),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: 10,
              itemBuilder: (context, index) {
                final isSelected = index == 0;
                return _ChatListItem(
                  title: '对话 ${index + 1}',
                  subtitle: '最后消息预览...',
                  time: '10:30',
                  isSelected: isSelected,
                  onTap: () => widget.onConversationSelected?.call(index.toString()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildAssistantPicker(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final assistantState = ref.watch(currentAssistantProvider);
    final currentAssistant = assistantState.currentAssistant;
    
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _showAssistantSwitchDialog(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: colorScheme.surfaceContainerHighest,
                  child: Icon(
                    Icons.smart_toy,
                    size: 18,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentAssistant?.name ?? '加载中...',
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        currentAssistant?.modelId ?? 'GPT-4',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.unfold_more,
                  size: 20,
                  color: colorScheme.outline,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAssistantSwitchDialog(BuildContext context) {
    final assistantState = ref.read(currentAssistantProvider);
    final assistants = assistantState.allAssistants;
    final currentId = assistantState.currentAssistant?.id;
    
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('选择助手'),
          content: SizedBox(
            width: double.maxFinite,
            height: 300,
            child: assistants.isEmpty
                ? const Center(child: Text('暂无可用助手'))
                : ListView.builder(
                    itemCount: assistants.length,
                    itemBuilder: (context, index) {
                      final assistant = assistants[index];
                      final isSelected = assistant.id == currentId;
                      
                      return ListTile(
                        leading: CircleAvatar(
                          radius: 20,
                          backgroundColor: isSelected 
                              ? Theme.of(context).colorScheme.primaryContainer
                              : Theme.of(context).colorScheme.surfaceContainerHighest,
                          child: Icon(
                            Icons.smart_toy,
                            size: 20,
                            color: isSelected 
                                ? Theme.of(context).colorScheme.onPrimaryContainer
                                : Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                        title: Text(assistant.name),
                        subtitle: Text(assistant.modelId ?? '未配置模型'),
                        trailing: isSelected 
                            ? Icon(Icons.check, color: Theme.of(context).colorScheme.primary)
                            : null,
                        onTap: () {
                          ref.read(currentAssistantProvider.notifier)
                              .switchAssistant(assistant);
                          Navigator.pop(dialogContext);
                        },
                      );
                    },
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('关闭'),
            ),
          ],
        );
      },
    );
  }
  
  Widget _buildBottomActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          const SizedBox(width: 4),
          _CircleActionButton(
            icon: Icons.smart_toy_outlined,
            tooltip: '助手设置',
            onPressed: () => context.push('/settings/assistants'),
          ),
          const SizedBox(width: 8),
          _CircleActionButton(
            icon: Icons.extension_outlined,
            tooltip: '拓展功能',
            onPressed: () => context.push('/settings/mcp'),
          ),
          const SizedBox(width: 8),
          _CircleActionButton(
            icon: Icons.favorite_outline,
            tooltip: '收藏',
            onPressed: () => context.push('/favorite'),
          ),
          const SizedBox(width: 8),
          _CircleActionButton(
            icon: Icons.bar_chart_outlined,
            tooltip: '统计',
            onPressed: () => context.push('/stats'),
          ),
          const Spacer(),
          _CircleActionButton(
            icon: Icons.settings_outlined,
            tooltip: '设置',
            onPressed: () => context.push('/settings'),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}

class _ChatListItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final bool isSelected;
  final VoidCallback? onTap;
  
  const _ChatListItem({
    required this.title,
    required this.subtitle,
    required this.time,
    this.isSelected = false,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Material(
      color: isSelected ? colorScheme.primaryContainer : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Icon(
                Icons.chat_bubble_outline,
                size: 20,
                color: isSelected 
                    ? colorScheme.onPrimaryContainer 
                    : colorScheme.outline,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        color: isSelected 
                            ? colorScheme.onPrimaryContainer 
                            : null,
                      ),
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isSelected 
                            ? colorScheme.onPrimaryContainer.withValues(alpha: 0.7)
                            : colorScheme.outline,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                time,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colorScheme.outline,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  
  const _CircleActionButton({
    required this.icon,
    required this.tooltip,
    this.onPressed,
  });
  
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colorScheme.primaryContainer.withValues(alpha: 0.5),
          ),
          child: Icon(
            icon,
            size: 20,
            color: colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
