import 'dart:async';
import 'dart:convert';
import 'dart:io';
import '../../../core/utils/logger.dart';
import '../models/mcp_models.dart';
import 'mcp_client.dart';

class StdioMcpClient implements McpClient {
  Process? _process;
  final _connectionStateController = StreamController<McpConnectionState>.broadcast();
  int _requestId = 0;
  final _pendingRequests = <int, Completer<Map<String, dynamic>>>{};
  late McpServerConfig _config;
  String? _buffer;

  StdioMcpClient();

  @override
  McpServerConfig get config => _config;

  @override
  bool get isConnected => _process != null;

  @override
  Stream<McpConnectionState> get connectionState => _connectionStateController.stream;

  @override
  Future<void> connect(McpServerConfig config) async {
    _config = config;
    _connectionStateController.add(McpConnectionState.connecting);

    try {
      _process = await Process.start(
        config.command,
        config.args,
        environment: {
          ...Platform.environment,
          ...config.env,
        },
        runInShell: true,
      );

      _buffer = '';

      _process!.stdout.transform(utf8.decoder).listen(_handleStdout);
      _process!.stderr.transform(utf8.decoder).listen((data) {
        Logger.debug('MCP stderr: $data');
      });

      _process!.exitCode.then((code) {
        if (code != 0) {
          Logger.warning('MCP process exited with code $code');
          _connectionStateController.add(McpConnectionState.disconnected);
        }
        _process = null;
      });

      await Future.delayed(const Duration(milliseconds: 500));
      _connectionStateController.add(McpConnectionState.connected);
    } catch (e) {
      Logger.error('Failed to start MCP server', error: e);
      _connectionStateController.add(McpConnectionState.error);
      rethrow;
    }
  }

  void _handleStdout(String data) {
    _buffer = (_buffer ?? '') + data;
    final lines = _buffer!.split('\n');
    _buffer = lines.removeLast();

    for (final line in lines) {
      if (line.trim().isEmpty) continue;
      try {
        final message = jsonDecode(line.trim()) as Map<String, dynamic>;
        _handleMessage(message);
      } catch (e) {
        Logger.warning('Failed to parse MCP message: $line', error: e);
      }
    }
  }

  void _handleMessage(Map<String, dynamic> message) {
    if (message.containsKey('id')) {
      final id = message['id'] as int;
      final completer = _pendingRequests.remove(id);
      completer?.complete(message);
    }
  }

  Future<Map<String, dynamic>> _sendRequest(String method, [Map<String, dynamic>? params]) async {
    if (!isConnected) throw Exception('MCP client not connected');

    final id = ++_requestId;
    final completer = Completer<Map<String, dynamic>>();
    _pendingRequests[id] = completer;

    final request = {
      'jsonrpc': '2.0',
      'id': id,
      'method': method,
      if (params != null) 'params': params,
    };

    final jsonLine = '${jsonEncode(request)}\n';
    _process?.stdin.write(jsonLine);

    return completer.future.timeout(
      const Duration(seconds: 30),
      onTimeout: () {
        _pendingRequests.remove(id);
        throw TimeoutException('MCP request timeout: $method');
      },
    );
  }

  @override
  Future<void> disconnect() async {
    if (_process != null) {
      _process?.kill();
      _process = null;
      _connectionStateController.add(McpConnectionState.disconnected);
    }
  }

  @override
  Future<List<McpTool>> listTools() async {
    final response = await _sendRequest('tools/list');
    final toolsRaw = response['result']?['tools'] as List<dynamic>? ?? [];
    return toolsRaw.map((t) => McpTool(
      name: t['name'] as String,
      description: t['description'] as String? ?? '',
      inputSchema: (t['inputSchema'] as Map<String, dynamic>?) ?? {},
    )).toList();
  }

  @override
  Future<McpResult> callTool(String toolName, Map<String, dynamic> arguments) async {
    try {
      final response = await _sendRequest('tools/call', {
        'name': toolName,
        'arguments': arguments,
      });

      final result = response['result'];
      if (result == null || result['isError'] == true) {
        return McpResult(
          isSuccess: false,
          error: result?['content']?.toString() ?? 'Unknown error',
          isErrorResponse: true,
        );
      }

      final contents = result['content'] as List<dynamic>? ?? [];
      final textContents = <McpTextContent>[];
      final imageContents = <McpImageContent>[];

      for (final c in contents) {
        if (c['type'] == 'text') {
          textContents.add(McpTextContent(type: 'text', text: c['text'] as String));
        } else if (c['type'] == 'image') {
          imageContents.add(McpImageContent(
            type: 'image',
            data: c['data'] as String,
            mimeType: c['mimeType'] as String,
          ));
        }
      }

      return McpResult(
        isSuccess: true,
        textContents: textContents,
        imageContents: imageContents,
      );
    } catch (e) {
      return McpResult(isSuccess: false, error: e.toString());
    }
  }

  void dispose() {
    disconnect();
    _connectionStateController.close();
  }
}
