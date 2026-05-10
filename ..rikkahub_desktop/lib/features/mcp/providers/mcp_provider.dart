import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../core/utils/error_handler.dart';
import '../models/mcp_models.dart';
import '../services/mcp_client.dart';
import '../services/stdio_mcp_client.dart';

part 'mcp_provider.freezed.dart';

final mcpProvider = StateNotifierProvider<McpNotifier, McpState>((ref) {
  return McpNotifier();
});

@freezed
class McpState with _$McpState {
  const factory McpState({
    @Default([]) List<McpServerConfig> servers,
    @Default({}) Map<String, List<McpTool>> serverTools,
    @Default({}) Map<String, McpConnectionState> connectionStates,
    String? activeServerId,
    String? error,
  }) = _McpState;
}

class McpNotifier extends StateNotifier<McpState> {
  final Map<String, McpClient> _clients = {};

  McpNotifier() : super(const McpState());

  /// 添加服务器配置
  void addServer(McpServerConfig config) {
    state = state.copyWith(servers: [...state.servers, config]);
  }

  /// 移除服务器配置
  void removeServer(String id) {
    _clients[id]?.disconnect();
    _clients.remove(id);
    state = state.copyWith(
      servers: state.servers.where((s) => s.id != id).toList(),
    );
  }

  /// 连接到服务器
  Future<bool> connectToServer(String id) async {
    final config = state.servers.where((s) => s.id == id).firstOrNull;
    if (config == null) return false;

    try {
      state = state.copyWith(connectionStates: {...state.connectionStates, id: McpConnectionState.connecting});

      final client = StdioMcpClient();
      _clients[id] = client;

      await client.connect(config);

      client.connectionState.listen((newState) {
        if (mounted) {
          state = state.copyWith(connectionStates: {...state.connectionStates, id: newState});
        }
      });

      final tools = await client.listTools();

      state = state.copyWith(
        connectionStates: {...state.connectionStates, id: McpConnectionState.connected},
        serverTools: {...state.serverTools, id: tools},
        activeServerId: id,
        error: null,
      );
      return true;
    } catch (e) {
      ErrorHandler.handleError(e, null);
      state = state.copyWith(
        connectionStates: {...state.connectionStates, id: McpConnectionState.error},
        error: ErrorHandler.toAppException(e).userFriendlyMessage,
      );
      return false;
    }
  }

  /// 断开服务器连接
  Future<void> disconnectFromServer(String id) async {
    await _clients[id]?.disconnect();
    _clients.remove(id);
    state = state.copyWith(
      connectionStates: {...state.connectionStates, id: McpConnectionState.disconnected},
      activeServerId: state.activeServerId == id ? null : state.activeServerId,
    );
  }

  /// 调用工具
  Future<McpResult> callTool(String serverId, String toolName, Map<String, dynamic> arguments) async {
    final client = _clients[serverId];
    if (client == null || !client.isConnected) {
      return McpResult(isSuccess: false, error: 'Server not connected');
    }
    return client.callTool(toolName, arguments);
  }

  /// 获取指定服务器的工具列表
  List<McpTool>? getToolsForServer(String serverId) => state.serverTools[serverId];

  /// 获取所有可用工具（来自所有已连接的服务器）
  List<MapEntry<String, McpTool>> getAllAvailableTools() {
    final results = <MapEntry<String, McpTool>>[];
    for (final entry in state.serverTools.entries) {
      for (final tool in entry.value) {
        results.add(MapEntry('${entry.key}:${tool.name}', tool));
      }
    }
    return results;
  }

  @override
  void dispose() {
    for (final client in _clients.values) {
      client.disconnect();
    }
    _clients.clear();
    super.dispose();
  }
}
