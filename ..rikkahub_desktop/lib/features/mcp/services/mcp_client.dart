import 'dart:async';
import '../models/mcp_models.dart';

abstract class McpClient {
  Future<void> connect(McpServerConfig config);
  Future<void> disconnect();
  Future<List<McpTool>> listTools();
  Future<McpResult> callTool(String toolName, Map<String, dynamic> arguments);
  Stream<McpConnectionState> get connectionState;
  bool get isConnected;
  McpServerConfig get config;
}
