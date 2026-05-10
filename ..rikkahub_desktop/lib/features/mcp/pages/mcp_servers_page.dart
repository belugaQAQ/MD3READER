import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/mcp_models.dart';
import '../providers/mcp_provider.dart';

class McpServersPage extends ConsumerWidget {
  const McpServersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mcpState = ref.watch(mcpProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text('MCP Servers')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Configured Servers',
                  style: theme.textTheme.titleMedium,
                ),
                FilledButton.icon(
                  onPressed: () => _showAddServerDialog(context, ref),
                  icon: const Icon(Icons.add),
                  label: const Text('Add Server'),
                ),
              ],
            ),
          ),
          Expanded(
            child: mcpState.servers.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.extension, size: 64, color: theme.colorScheme.outline),
                        const SizedBox(height: 16),
                        Text(
                          'No MCP servers configured',
                          style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Add a server to enable AI tool calling capabilities',
                          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.outline),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: mcpState.servers.length,
                    itemBuilder: (context, index) => _buildServerCard(context, ref, mcpState, index),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildServerCard(BuildContext context, WidgetRef ref, McpState state, int index) {
    final server = state.servers[index];
    final connState = state.connectionStates[server.id] ?? McpConnectionState.disconnected;
    final tools = state.serverTools[server.id] ?? [];
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(
          Icons.terminal,
          color: _getConnectionColor(connState),
        ),
        title: Text(server.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${server.command} ${server.args.join(' ')}',
                style: theme.textTheme.bodySmall),
            if (tools.isNotEmpty)
              Text('${tools.length} tools available',
                  style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.primary)),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildStatusChip(connState, theme),
            PopupMenuButton<String>(
              onSelected: (value) => _handleMenuAction(context, ref, value, server),
              itemBuilder: (context) => [
                if (connState != McpConnectionState.connected)
                  const PopupMenuItem(value: 'connect', child: Text('Connect')),
                if (connState == McpConnectionState.connected)
                  const PopupMenuItem(value: 'disconnect', child: Text('Disconnect')),
                const PopupMenuItem(value: 'edit', child: Text('Edit')),
                const PopupMenuItem(value: 'delete', child: Text('Delete'), enabled: false),
              ],
            ),
          ],
        ),
        onTap: () {
          if (connState == McpConnectionState.connected) {
            ref.read(mcpProvider.notifier).disconnectFromServer(server.id);
          } else {
            ref.read(mcpProvider.notifier).connectToServer(server.id);
          }
        },
      ),
    );
  }

  Color _getConnectionColor(McpConnectionState state) {
    switch (state) {
      case McpConnectionState.connected:
        return Colors.green;
      case McpConnectionState.connecting:
        return Colors.orange;
      case McpConnectionState.error:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildStatusChip(McpConnectionState state, ThemeData theme) {
    String label;
    Color color;

    switch (state) {
      case McpConnectionState.connected:
        label = 'Connected';
        color = Colors.green;
        break;
      case McpConnectionState.connecting:
        label = 'Connecting...';
        color = Colors.orange;
        break;
      case McpConnectionState.error:
        label = 'Error';
        color = Colors.red;
        break;
      default:
        label = 'Disconnected';
        color = Colors.grey;
    }

    return Chip(
      label: Text(label, style: TextStyle(fontSize: 11)),
      backgroundColor: color.withOpacity(0.1),
      side: BorderSide(color: color),
      padding: EdgeInsets.zero,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    );
  }

  void _handleMenuAction(BuildContext context, WidgetRef ref, String action, McpServerConfig server) {
    switch (action) {
      case 'connect':
        ref.read(mcpProvider.notifier).connectToServer(server.id);
        break;
      case 'disconnect':
        ref.read(mcpProvider.notifier).disconnectFromServer(server.id);
        break;
      case 'edit':
        // TODO: 编辑对话框
        break;
    }
  }

  void _showAddServerDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => _AddServerDialog(onSubmit: (config) {
        ref.read(mcpProvider.notifier).addServer(config);
        Navigator.pop(context);
      }),
    );
  }
}

class _AddServerDialog extends StatefulWidget {
  final Function(McpServerConfig) onSubmit;

  const _AddServerDialog({required this.onSubmit});

  @override
  State<_AddServerDialog> createState() => _AddServerDialogState();
}

class _AddServerDialogState extends State<_AddServerDialog> {
  final _nameController = TextEditingController();
  final _commandController = TextEditingController();
  final _argsController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _commandController.dispose();
    _argsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: const Text('Add MCP Server'),
      content: SizedBox(
        width: 450,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Name *')),
            const SizedBox(height: 12),
            TextField(controller: _commandController, decoration: const InputDecoration(labelText: 'Command *')),
            const SizedBox(height: 12),
            TextField(controller: _argsController, decoration: const InputDecoration(labelText: 'Arguments (space separated)')),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(
          onPressed: () {
            if (_nameController.text.isNotEmpty && _commandController.text.isNotEmpty) {
              widget.onSubmit(McpServerConfig(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                name: _nameController.text,
                command: _commandController.text,
                args: _argsController.text.split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toList(),
              ));
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
