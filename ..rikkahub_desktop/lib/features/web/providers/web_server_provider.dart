import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/error_handler.dart';
import '../models/web_server_state.dart';
import '../services/web_server_service.dart';

final webServerProvider = StateNotifierProvider<WebServerNotifier, WebServerState>((ref) {
  return WebServerNotifier();
});

class WebServerNotifier extends StateNotifier<WebServerState> {
  final WebServerService _service = WebServerService();

  WebServerNotifier() : super(const WebServerState());

  /// 启动服务器
  Future<bool> startServer({
    required int port,
    String? password,
    bool localOnly = true,
  }) async {
    state = state.copyWith(isStarting: true, error: null);

    try {
      await _service.start(
        port: port,
        password: password,
        localOnly: localOnly,
      );

      state = WebServerState(
        isRunning: true,
        port: port,
        address: _service.address,
        hasPassword: password != null,
        localOnly: localOnly,
        startedAt: DateTime.now(),
      );
      return true;
    } catch (e) {
      ErrorHandler.handleError(e, null);
      state = const WebServerState(error: 'Failed to start server');
      return false;
    }
  }

  /// 停止服务器
  Future<void> stopServer() async {
    await _service.stop();
    state = const WebServerState();
  }

  /// 获取访问地址
  String? get address => _service.address;

  /// 生成认证 token（如果启用了密码）
  String generateAuthToken() => _service.generateToken();

  @override
  void dispose() {
    stopServer();
    super.dispose();
  }
}
