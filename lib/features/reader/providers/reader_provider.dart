import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' show Value;
import '../../../data/datasources/local/database/app_database.dart';
import '../../../data/models/reader_config.dart';
import '../../../data/repositories/book_repository.dart';
import '../../../data/repositories/reading_progress_repository.dart';
import '../../../data/repositories/replace_rule_repository.dart';
import '../engine/models/book_content.dart';
import '../engine/models/chapter.dart';
import '../engine/book_parser_factory.dart';
import '../engine/content_filter.dart';

/// 阅读器状态
class ReaderState {
  final BookContent? content;
  final int currentChapter;
  final int currentPage;
  final bool isLoading;
  final String? error;
  final ReaderConfig config;
  final bool showMenu;

  const ReaderState({
    this.content,
    this.currentChapter = 0,
    this.currentPage = 0,
    this.isLoading = false,
    this.error,
    this.config = const ReaderConfig(),
    this.showMenu = false,
  });

  ReaderState copyWith({
    BookContent? content,
    int? currentChapter,
    int? currentPage,
    bool? isLoading,
    String? error,
    ReaderConfig? config,
    bool? showMenu,
  }) {
    return ReaderState(
      content: content ?? this.content,
      currentChapter: currentChapter ?? this.currentChapter,
      currentPage: currentPage ?? this.currentPage,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      config: config ?? this.config,
      showMenu: showMenu ?? this.showMenu,
    );
  }

  /// 获取当前章节
  Chapter? get currentChapterData {
    if (content == null || currentChapter >= content!.chapters.length) return null;
    return content!.chapters[currentChapter];
  }

  /// 获取总章节数
  int get totalChapters => content?.chapters.length ?? 0;

  /// 是否有上一章
  bool get hasPreviousChapter => currentChapter > 0;

  /// 是否有下一章
  bool get hasNextChapter =>
      content != null && currentChapter < content!.chapters.length - 1;
}

/// 阅读器状态管理
class ReaderNotifier extends StateNotifier<ReaderState> {
  final BookRepository _bookRepository;
  final ReadingProgressRepository _progressRepository;
  final ReplaceRuleRepository _replaceRuleRepository;

  ReaderNotifier(
    this._bookRepository,
    this._progressRepository,
    this._replaceRuleRepository,
  ) : super(const ReaderState());

  /// 加载书籍
  Future<void> loadBook(int bookId) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // 从数据库获取书籍信息
      final book = await _bookRepository.getBookById(bookId);

      // 解析书籍内容
      final content = await BookParserFactory.parse(book.filePath);

      // 获取替换规则并应用
      final rules = await _replaceRuleRepository.getEnabledRules();
      final filter = ContentFilter(
        rules: rules
            .map((r) => ReplaceRuleData(
                  name: r.name,
                  pattern: r.pattern,
                  replacement: r.replacement,
                  isEnabled: r.isEnabled,
                  scope: r.scope,
                ))
            .toList(),
      );

      final filteredChapters =
          content.chapters.map((ch) => filter.apply(ch)).toList();
      final filteredContent = BookContent(
        title: content.title,
        author: content.author,
        coverPath: content.coverPath,
        chapters: filteredChapters,
        toc: content.toc,
      );

      // 恢复阅读进度
      final progress = await _progressRepository.getProgress(bookId);
      int chapterIndex = 0;
      int pageIndex = 0;
      if (progress != null) {
        chapterIndex = progress.chapterIndex.clamp(0, filteredChapters.length - 1);
        pageIndex = progress.pageIndex;
      }

      // 更新最后阅读时间
      await _bookRepository.updateLastRead(bookId);

      state = state.copyWith(
        content: filteredContent,
        currentChapter: chapterIndex,
        currentPage: pageIndex,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// 翻到下一页
  void nextPage() {
    final chapter = state.currentChapterData;
    if (chapter == null) return;

    state = state.copyWith(currentPage: state.currentPage + 1);
  }

  /// 翻到上一页
  void previousPage() {
    if (state.currentPage > 0) {
      state = state.copyWith(currentPage: state.currentPage - 1);
    } else if (state.hasPreviousChapter) {
      // 回到上一章
      goToChapter(state.currentChapter - 1);
    }
  }

  /// 跳转到指定章节
  void goToChapter(int index) {
    if (state.content == null) return;
    if (index < 0 || index >= state.content!.chapters.length) return;
    state = state.copyWith(
      currentChapter: index,
      currentPage: 0,
    );
  }

  /// 切换菜单显示
  void toggleMenu() {
    state = state.copyWith(showMenu: !state.showMenu);
  }

  /// 隐藏菜单
  void hideMenu() {
    if (state.showMenu) {
      state = state.copyWith(showMenu: false);
    }
  }

  /// 更新阅读配置
  void updateConfig(ReaderConfig config) {
    state = state.copyWith(config: config);
  }

  /// 保存阅读进度
  Future<void> saveProgress(int bookId) async {
    await _progressRepository.upsertProgress(
      ReadingProgressTableCompanion(
        bookId: Value(bookId),
        chapterIndex: Value(state.currentChapter),
        pageIndex: Value(state.currentPage),
        progress: Value(_calculateProgress()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// 计算阅读进度百分比
  double _calculateProgress() {
    if (state.content == null || state.content!.chapters.isEmpty) return 0.0;
    final total = state.content!.chapters.length;
    if (total <= 1) return 1.0;
    return state.currentChapter / total;
  }
}

/// 阅读器 Provider
final readerProvider =
    StateNotifierProvider.autoDispose<ReaderNotifier, ReaderState>((ref) {
  final bookRepo = ref.watch(bookRepositoryProvider);
  final progressRepo = ref.watch(readingProgressRepositoryProvider);
  final replaceRuleRepo = ref.watch(replaceRuleRepositoryProvider);
  return ReaderNotifier(bookRepo, progressRepo, replaceRuleRepo);
});
