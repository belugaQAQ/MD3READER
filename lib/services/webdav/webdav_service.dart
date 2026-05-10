import 'dart:convert';
import 'package:webdav_client/webdav_client.dart' as webdav;
import '../../data/datasources/local/preferences/app_preferences.dart';
import '../../core/utils/logger.dart';

class WebDavService {
  final AppPreferences _prefs;

  WebDavService(this._prefs);

  /// 创建 WebDAV 客户端
  webdav.Client? _createClient() {
    final url = _prefs.webdavUrl;
    final user = _prefs.webdavUser;
    final password = _prefs.webdavPassword;

    if (url == null || url.isEmpty || user == null || user.isEmpty) {
      return null;
    }

    try {
      final client = webdav.newClient(
        url,
        user: user,
        password: password ?? '',
        debug: false,
      );
      client.setConnectTimeout(8000);
      client.setSendTimeout(8000);
      client.setReceiveTimeout(8000);
      return client;
    } catch (e) {
      AppLogger.error('创建 WebDAV 客户端失败', 'WebDavService', e);
      return null;
    }
  }

  /// 测试 WebDAV 连接
  Future<bool> testConnection() async {
    final client = _createClient();
    if (client == null) {
      throw Exception('WebDAV 配置不完整，请检查地址、用户名和密码');
    }

    try {
      await client.ping();
      return true;
    } catch (e) {
      AppLogger.error('WebDAV 连接测试失败', 'WebDavService', e);
      throw Exception('连接失败: $e');
    }
  }

  /// 备份数据到 WebDAV
  Future<void> backup(Map<String, dynamic> data) async {
    final client = _createClient();
    if (client == null) {
      throw Exception('WebDAV 配置不完整，请检查地址、用户名和密码');
    }

    try {
      // 确保根目录存在
      try {
        await client.mkdir('/');
      } catch (_) {
        // 目录可能已存在，忽略错误
      }

      // 序列化数据为 JSON
      final jsonStr = const JsonEncoder.withIndent('  ').convert(data);
      final bytes = utf8.encode(jsonStr);

      // 上传到 WebDAV
      await client.write('/ebook_reader_backup.json', bytes);
      AppLogger.info('WebDAV 备份成功', 'WebDavService');
    } catch (e) {
      AppLogger.error('WebDAV 备份失败', 'WebDavService', e);
      throw Exception('备份失败: $e');
    }
  }

  /// 从 WebDAV 恢复数据
  Future<Map<String, dynamic>> restore() async {
    final client = _createClient();
    if (client == null) {
      throw Exception('WebDAV 配置不完整，请检查地址、用户名和密码');
    }

    try {
      final bytes = await client.read('/ebook_reader_backup.json');
      final jsonStr = utf8.decode(bytes);
      final data = jsonDecode(jsonStr) as Map<String, dynamic>;
      AppLogger.info('WebDAV 恢复成功', 'WebDavService');
      return data;
    } catch (e) {
      AppLogger.error('WebDAV 恢复失败', 'WebDavService', e);
      throw Exception('恢复失败: $e');
    }
  }
}
