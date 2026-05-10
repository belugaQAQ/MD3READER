import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class WebServerService {
  HttpServer? _server;
  int _port = 8080;
  String? _password;
  bool _localOnly = true;
  final _connections = <HttpRequest>[];

  bool get isRunning => _server != null;
  int? get port => isRunning ? _port : null;
  String get address => isRunning ? 'http://localhost:$_port' : '';

  Future<void> start({
    required int port,
    String? password,
    bool localOnly = true,
    String corsOrigin = '*',
  }) async {
    if (isRunning) throw Exception('Server already running');

    _port = port;
    _password = password;
    _localOnly = localOnly;

    try {
      _server = await HttpServer.bind(
        localOnly ? InternetAddress.loopbackIPv4 : InternetAddress.anyIPv4,
        port,
      );

      _server!.listen(_handleRequest, onError: (e) => print('Server error: $e'));

      print('Web server started on http://localhost:$port');
    } catch (e) {
      _server = null;
      rethrow;
    }
  }

  void _handleRequest(HttpRequest request) async {
    final response = request.response;

    if (_localOnly && request.connectionInfo?.remoteAddress.isLoopback != true) {
      response
        ..statusCode = HttpStatus.forbidden
        ..write(jsonEncode({'error': 'Local access only'}))
        ..headers.contentType = ContentType.json;
      await response.close();
      return;
    }

    final path = request.uri.path;

    if (_password != null && !_isAuthRequest(request)) {
      response
        ..statusCode = HttpStatus.unauthorized
        ..headers.set('WWW-Authenticate', 'Basic realm="RikkaHub"')
        ..write(jsonEncode({'error': 'Unauthorized'}))
        ..headers.contentType = ContentType.json;
      await response.close();
      return;
    }

    switch (request.method) {
      case 'GET':
        await _handleGet(request, response);
        break;
      case 'POST':
        await _handlePost(request, response);
        break;
      case 'PUT':
        await _handlePut(request, response);
        break;
      default:
        response.statusCode = HttpStatus.methodNotAllowed;
        await response.close();
    }
  }

  bool _isAuthRequest(HttpRequest request) {
    final authHeader = request.headers.value('authorization');
    if (authHeader == null || _password == null) return false;

    if (!authHeader.startsWith('Basic ')) return false;

    final encoded = authHeader.substring(6);
    final decoded = String.fromCharCodes(base64Url.decode(encoded));
    return decoded == ':$_password';
  }

  Future<void> _handleGet(HttpRequest request, HttpResponse response) async {
    final path = request.uri.path;
    final query = request.uri.queryParameters;

    switch (path) {
      case '/api/status':
        await _writeJson(response, {
          'status': 'ok',
          'version': '2.1.7',
          'platform': Platform.operatingSystem,
          'uptime': DateTime.now().toIso8601String(),
        });
        break;

      case '/api/conversations':
        await _writeJson(response, {'conversations': [], 'total': 0});
        break;

      case '/api/settings':
        await _writeJson(response, {});
        break;

      case '/':
      case '/index.html':
        response.headers.contentType = ContentType.html;
        response.write(_getHtmlContent());
        await response.close();
        break;

      default:
        response.statusCode = HttpStatus.notFound;
        await _closeWithCors(response);
    }
  }

  Future<void> _handlePost(HttpRequest request, HttpResponse response) async {
    final path = request.uri.path;
    final body = await _readBody(request);

    switch (path) {
      case '/api/conversations/messages':
        await _writeJson(response, {'messageId': '', 'response': ''});
        break;
      default:
        response.statusCode = HttpStatus.notFound;
        await _closeWithCors(response);
    }
  }

  Future<void> _handlePut(HttpRequest request, HttpResponse response) async {
    final body = await _readBody(request);

    switch (request.uri.path) {
      case '/api/settings':
        await _writeJson(response, {'success': true});
        break;
      default:
        response.statusCode = HttpStatus.notFound;
        await _closeWithCors(response);
    }
  }

  Future<String> _readBody(HttpRequest request) async {
    final content = await utf8.decoder.bind(request).join();
    return content;
  }

  Future<void> _writeJson(HttpResponse response, Map<String, dynamic> data) async {
    response
      ..statusCode = HttpStatus.ok
      ..headers.contentType = ContentType.json
      ..write(jsonEncode(data));
    await _closeWithCors(response);
  }

  Future<void> _closeWithCors(HttpResponse response) async {
    response.headers.set('Access-Control-Allow-Origin', '*');
    response.headers.set('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS');
    response.headers.set('Access-Control-Allow-Headers', 'Content-Type, Authorization');
    await response.close();
  }

  String _getHtmlContent() => '''
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>RikkaHub Web</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif; background: #f5f5f5; color: #1c1b1f; }
    .container { max-width: 800px; margin: 40px auto; padding: 20px; }
    h1 { font-size: 24px; margin-bottom: 16px; color: #6750a4; }
    .card { background: white; border-radius: 12px; padding: 24px; box-shadow: 0 1px 3px rgba(0,0,0,0.12); margin-bottom: 16px; }
    .status { display: flex; align-items: center; gap: 8px; color: #381e72; font-size: 14px; }
    .dot { width: 8px; height: 8px; background: #4caf50; border-radius: 50%; }
    p { color: #49454f; line-height: 1.6; }
    a { color: #6750a4; text-decoration: none; }
    a:hover { text-decoration: underline; }
  </style>
</head>
<body>
  <div class="container">
    <div class="card">
      <h1>RikkaHub Web Interface</h1>
      <div class="status"><span class="dot"></span> Server Running</div>
      <p style="margin-top: 16px;">This is the RikkaHub web interface endpoint.</p>
      <p>The full React-based frontend will be available here when built from the web-ui directory.</p>
      <p style="margin-top: 16px;">API endpoints available at /api/*</p>
    </div>
  </div>
</body>
</html>
''';

  Future<void> stop() async {
    if (_server != null) {
      await _server!.close(force: true);
      _server = null;
    }
  }

  String generateToken() {
    final payload = '${DateTime.now().millisecondsSinceEpoch}:${_password ?? ""}';
    return sha256.convert(utf8.encode(payload)).toString();
  }
}
