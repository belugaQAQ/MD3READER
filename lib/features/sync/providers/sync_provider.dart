import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/datasources/local/database/app_database.dart';
import '../../../data/datasources/local/preferences/app_preferences.dart';
import '../../../data/providers/preferences_provider.dart';
import '../../../data/repositories/book_repository.dart';
import '../../../data/repositories/book_group_repository.dart';
import '../../../data/repositories/bookmark_repository.dart';
import '../../../data/repositories/reading_progress_repository.dart';
import '../../../data/repositories/replace_rule_repository.dart';
import '../../../data/repositories/read_record_repository.dart';
import '../../../services/webdav/webdav_service.dart';
import '../../../core/utils/logger.dart';

/// 同步状态
class SyncState {
  final bool isSyncing;
  final DateTime? lastSyncTime;
  final String? error;

  const SyncState({
    this.isSyncing = false,
    this.lastSyncTime,
    this.error,
  });

  SyncState copyWith({
    bool? isSyncing,
    DateTime? lastSyncTime,
    String? error,
  }) {
    return SyncState(
      isSyncing: isSyncing ?? this.isSyncing,
      lastSyncTime: lastSyncTime ?? this.lastSyncTime,
      error: error,
    );
  }
}

/// 同步状态管理
class SyncNotifier extends StateNotifier<SyncState> {
  final WebDavService _webdavService;
  final BookRepository _bookRepository;
  final BookGroupRepository _bookGroupRepository;
  final BookmarkRepository _bookmarkRepository;
  final ReadingProgressRepository _readingProgressRepository;
  final ReplaceRuleRepository _replaceRuleRepository;
  final ReadRecordRepository _readRecordRepository;
  final SharedPreferences _sharedPrefs;

  SyncNotifier(
    this._webdavService,
    this._bookRepository,
    this._bookGroupRepository,
    this._bookmarkRepository,
    this._readingProgressRepository,
    this._replaceRuleRepository,
    this._readRecordRepository,
    this._sharedPrefs,
  ) : super(const SyncState()) {
    _loadLastSyncTime();
  }

  void _loadLastSyncTime() {
    final millis = _sharedPrefs.getInt('last_sync_time');
    if (millis != null) {
      state = state.copyWith(lastSyncTime: DateTime.fromMillisecondsSinceEpoch(millis));
    }
  }

  Future<void> _saveLastSyncTime() async {
    final now = DateTime.now();
    await _sharedPrefs.setInt('last_sync_time', now.millisecondsSinceEpoch);
    state = state.copyWith(lastSyncTime: now);
  }

  /// 测试 WebDAV 连接
  Future<bool> testConnection() async {
    try {
      return await _webdavService.testConnection();
    } catch (e) {
      AppLogger.error('WebDAV 连接测试失败', 'SyncNotifier', e);
      rethrow;
    }
  }

  /// 备份所有数据到 WebDAV
  Future<void> backup() async {
    state = state.copyWith(isSyncing: true, error: null);
    try {
      final data = <String, dynamic>{};

      // 收集书籍数据
      final books = await _bookRepository.getAllBooks();
      data['books'] = books.map((b) => _bookToMap(b)).toList();

      // 收集分组数据
      final groups = await _bookGroupRepository.getAllGroups();
      data['bookGroups'] = groups.map((g) => _bookGroupToMap(g)).toList();

      // 收集书签数据
      final allBookmarks = <Map<String, dynamic>>[];
      for (final book in books) {
        final bookmarks = await _bookmarkRepository.getBookmarksByBook(book.id);
        allBookmarks.addAll(bookmarks.map((bm) => _bookmarkToMap(bm)));
      }
      data['bookmarks'] = allBookmarks;

      // 收集阅读进度数据
      final allProgress = <Map<String, dynamic>>[];
      for (final book in books) {
        final progress = await _readingProgressRepository.getProgress(book.id);
        if (progress != null) {
          allProgress.add(_readingProgressToMap(progress));
        }
      }
      data['readingProgress'] = allProgress;

      // 收集替换规则数据
      final rules = await _replaceRuleRepository.getAllRules();
      data['replaceRules'] = rules.map((r) => _replaceRuleToMap(r)).toList();

      // 收集阅读记录数据
      final allRecords = <Map<String, dynamic>>[];
      for (final book in books) {
        final records = await _readRecordRepository.getRecordsByBook(book.id);
        allRecords.addAll(records.map((r) => _readRecordToMap(r)));
      }
      data['readRecords'] = allRecords;

      // 添加备份时间戳
      data['backupTime'] = DateTime.now().toIso8601String();
      data['version'] = 1;

      await _webdavService.backup(data);
      await _saveLastSyncTime();

      state = state.copyWith(isSyncing: false);
      AppLogger.info('备份成功', 'SyncNotifier');
    } catch (e) {
      state = state.copyWith(isSyncing: false, error: e.toString());
      AppLogger.error('备份失败', 'SyncNotifier', e);
      rethrow;
    }
  }

  /// 从 WebDAV 恢复数据
  Future<void> restore() async {
    state = state.copyWith(isSyncing: true, error: null);
    try {
      final data = await _webdavService.restore();

      // 恢复分组
      final groupList = data['bookGroups'] as List<dynamic>?;
      if (groupList != null) {
        for (final g in groupList) {
          final map = g as Map<String, dynamic>;
          try {
            await _bookGroupRepository.insertGroup(BookGroupsTableCompanion(
              name: Value(map['name'] as String),
              sortIndex: Value(map['sortIndex'] as int? ?? 0),
              coverIds: Value(map['coverIds'] as String? ?? '[]'),
            ));
          } catch (e) {
            AppLogger.warning('恢复分组失败: $e', 'SyncNotifier');
          }
        }
      }

      // 恢复书籍
      final bookList = data['books'] as List<dynamic>?;
      final bookIdMap = <int, int>{}; // old id -> new id
      if (bookList != null) {
        for (final b in bookList) {
          final map = b as Map<String, dynamic>;
          try {
            final oldId = map['id'] as int;
            final newId = await _bookRepository.insertBook(BooksTableCompanion(
              title: Value(map['title'] as String),
              author: Value(map['author'] as String? ?? '未知'),
              coverPath: Value(map['coverPath'] as String?),
              filePath: Value(map['filePath'] as String),
              fileSize: Value(map['fileSize'] as int),
              format: Value(map['format'] as String),
              encoding: Value(map['encoding'] as String?),
              groupId: Value(map['groupId'] as int?),
              sortIndex: Value(map['sortIndex'] as int? ?? 0),
              isDeleted: Value(map['isDeleted'] as bool? ?? false),
            ));
            bookIdMap[oldId] = newId;
          } catch (e) {
            AppLogger.warning('恢复书籍失败: $e', 'SyncNotifier');
          }
        }
      }

      // 恢复书签
      final bookmarkList = data['bookmarks'] as List<dynamic>?;
      if (bookmarkList != null) {
        for (final bm in bookmarkList) {
          final map = bm as Map<String, dynamic>;
          final oldBookId = map['bookId'] as int;
          final newBookId = bookIdMap[oldBookId] ?? oldBookId;
          try {
            await _bookmarkRepository.insertBookmark(BookmarksTableCompanion(
              bookId: Value(newBookId),
              chapterIndex: Value(map['chapterIndex'] as int),
              pageIndex: Value(map['pageIndex'] as int),
              charOffset: Value(map['charOffset'] as int? ?? 0),
              selectedText: Value(map['selectedText'] as String),
              note: Value(map['note'] as String?),
            ));
          } catch (e) {
            AppLogger.warning('恢复书签失败: $e', 'SyncNotifier');
          }
        }
      }

      // 恢复阅读进度
      final progressList = data['readingProgress'] as List<dynamic>?;
      if (progressList != null) {
        for (final p in progressList) {
          final map = p as Map<String, dynamic>;
          final oldBookId = map['bookId'] as int;
          final newBookId = bookIdMap[oldBookId] ?? oldBookId;
          try {
            await _readingProgressRepository.upsertProgress(ReadingProgressTableCompanion(
              bookId: Value(newBookId),
              chapterIndex: Value(map['chapterIndex'] as int? ?? 0),
              pageIndex: Value(map['pageIndex'] as int? ?? 0),
              progress: Value(map['progress'] as double? ?? 0.0),
              charOffset: Value(map['charOffset'] as int? ?? 0),
            ));
          } catch (e) {
            AppLogger.warning('恢复阅读进度失败: $e', 'SyncNotifier');
          }
        }
      }

      // 恢复替换规则
      final ruleList = data['replaceRules'] as List<dynamic>?;
      if (ruleList != null) {
        for (final r in ruleList) {
          final map = r as Map<String, dynamic>;
          try {
            await _replaceRuleRepository.insertRule(ReplaceRulesTableCompanion(
              name: Value(map['name'] as String),
              pattern: Value(map['pattern'] as String),
              replacement: Value(map['replacement'] as String? ?? ''),
              isEnabled: Value(map['isEnabled'] as bool? ?? true),
              scope: Value(map['scope'] as String?),
              sortIndex: Value(map['sortIndex'] as int? ?? 0),
            ));
          } catch (e) {
            AppLogger.warning('恢复替换规则失败: $e', 'SyncNotifier');
          }
        }
      }

      // 恢复阅读记录
      final recordList = data['readRecords'] as List<dynamic>?;
      if (recordList != null) {
        for (final r in recordList) {
          final map = r as Map<String, dynamic>;
          final oldBookId = map['bookId'] as int;
          final newBookId = bookIdMap[oldBookId] ?? oldBookId;
          try {
            await _readRecordRepository.insertRecord(ReadRecordsTableCompanion(
              bookId: Value(newBookId),
              date: Value(map['date'] as String),
              durationSeconds: Value(map['durationSeconds'] as int? ?? 0),
              startChapter: Value(map['startChapter'] as int? ?? 0),
              endChapter: Value(map['endChapter'] as int? ?? 0),
            ));
          } catch (e) {
            AppLogger.warning('恢复阅读记录失败: $e', 'SyncNotifier');
          }
        }
      }

      await _saveLastSyncTime();
      state = state.copyWith(isSyncing: false);
      AppLogger.info('恢复成功', 'SyncNotifier');
    } catch (e) {
      state = state.copyWith(isSyncing: false, error: e.toString());
      AppLogger.error('恢复失败', 'SyncNotifier', e);
      rethrow;
    }
  }

  // 序列化辅助方法
  Map<String, dynamic> _bookToMap(Book b) => {
        'id': b.id,
        'title': b.title,
        'author': b.author,
        'coverPath': b.coverPath,
        'filePath': b.filePath,
        'fileSize': b.fileSize,
        'format': b.format,
        'encoding': b.encoding,
        'groupId': b.groupId,
        'sortIndex': b.sortIndex,
        'isDeleted': b.isDeleted,
      };

  Map<String, dynamic> _bookGroupToMap(BookGroup g) => {
        'id': g.id,
        'name': g.name,
        'sortIndex': g.sortIndex,
        'coverIds': g.coverIds,
      };

  Map<String, dynamic> _bookmarkToMap(Bookmark bm) => {
        'id': bm.id,
        'bookId': bm.bookId,
        'chapterIndex': bm.chapterIndex,
        'pageIndex': bm.pageIndex,
        'charOffset': bm.charOffset,
        'selectedText': bm.selectedText,
        'note': bm.note,
        'createdAt': bm.createdAt.toIso8601String(),
      };

  Map<String, dynamic> _readingProgressToMap(ReadingProgress p) => {
        'bookId': p.bookId,
        'chapterIndex': p.chapterIndex,
        'pageIndex': p.pageIndex,
        'progress': p.progress,
        'charOffset': p.charOffset,
        'updatedAt': p.updatedAt.toIso8601String(),
      };

  Map<String, dynamic> _replaceRuleToMap(ReplaceRule r) => {
        'id': r.id,
        'name': r.name,
        'pattern': r.pattern,
        'replacement': r.replacement,
        'isEnabled': r.isEnabled,
        'scope': r.scope,
        'sortIndex': r.sortIndex,
      };

  Map<String, dynamic> _readRecordToMap(ReadRecord r) => {
        'id': r.id,
        'bookId': r.bookId,
        'date': r.date,
        'durationSeconds': r.durationSeconds,
        'startChapter': r.startChapter,
        'endChapter': r.endChapter,
      };
}

/// WebDAV 服务 Provider
final webdavServiceProvider = Provider<WebDavService>((ref) {
  final prefsAsync = ref.watch(appPreferencesProvider);
  return prefsAsync.when(
    data: (prefs) => WebDavService(prefs),
    loading: () => WebDavService(AppPreferences(
      // 创建一个空的 preferences 作为占位，实际使用前会重新创建
      _EmptySharedPreferences(),
    )),
    error: (_, __) => WebDavService(AppPreferences(_EmptySharedPreferences())),
  );
});

/// 同步 Provider
final syncProvider = StateNotifierProvider<SyncNotifier, SyncState>((ref) {
  final webdavService = ref.watch(webdavServiceProvider);
  final bookRepo = ref.watch(bookRepositoryProvider);
  final bookGroupRepo = ref.watch(bookGroupRepositoryProvider);
  final bookmarkRepo = ref.watch(bookmarkRepositoryProvider);
  final progressRepo = ref.watch(readingProgressRepositoryProvider);
  final replaceRuleRepo = ref.watch(replaceRuleRepositoryProvider);
  final readRecordRepo = ref.watch(readRecordRepositoryProvider);
  final sharedPrefs = ref.watch(sharedPreferencesProvider);

  return sharedPrefs.when(
    data: (prefs) => SyncNotifier(
      webdavService,
      bookRepo,
      bookGroupRepo,
      bookmarkRepo,
      progressRepo,
      replaceRuleRepo,
      readRecordRepo,
      prefs,
    ),
    loading: () => SyncNotifier(
      webdavService,
      bookRepo,
      bookGroupRepo,
      bookmarkRepo,
      progressRepo,
      replaceRuleRepo,
      readRecordRepo,
      _EmptySharedPreferences(),
    ),
    error: (_, __) => SyncNotifier(
      webdavService,
      bookRepo,
      bookGroupRepo,
      bookmarkRepo,
      progressRepo,
      replaceRuleRepo,
      readRecordRepo,
      _EmptySharedPreferences(),
    ),
  );
});

/// 空的 SharedPreferences 实现，用于初始化时的占位
class _EmptySharedPreferences implements SharedPreferences {
  @override
  Future<bool> setInt(String key, int value) async => true;
  @override
  int? getInt(String key) => null;
  @override
  Future<bool> setString(String key, String value) async => true;
  @override
  String? getString(String key) => null;
  @override
  Future<bool> setBool(String key, bool value) async => true;
  @override
  bool? getBool(String key) => null;
  @override
  Future<bool> setDouble(String key, double value) async => true;
  @override
  double? getDouble(String key) => null;
  @override
  Future<bool> setStringList(String key, List<String> value) async => true;
  @override
  List<String>? getStringList(String key) => null;
  @override
  bool containsKey(String key) => false;
  @override
  Set<String> getKeys() => <String>{};
  @override
  Future<bool> commit() async => true;
  @override
  Future<bool> clear() async => true;
  @override
  Future<void> reload() async {}
  @override
  Future<bool> remove(String key) async => true;
  @override
  Object? get(String key) => null;
}
