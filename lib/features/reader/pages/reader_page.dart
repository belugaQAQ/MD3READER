import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../engine/models/reader_theme.dart';
import '../engine/text_style_resolver.dart';
import '../engine/content_renderer.dart';
import '../providers/reader_provider.dart';
import '../widgets/reader_menu.dart';
import '../widgets/reader_progress_bar.dart';
import '../../../data/models/reader_config.dart';
import '../../bookmark/providers/bookmark_provider.dart';

class ReaderPage extends ConsumerStatefulWidget {
  final int bookId;

  const ReaderPage({super.key, required this.bookId});

  @override
  ConsumerState<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends ConsumerState<ReaderPage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isAnimating = false;

  // 手势相关
  double _dragStartX = 0;
  double _dragDelta = 0;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );

    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _isAnimating = false;
      } else if (status == AnimationStatus.dismissed) {
        _isAnimating = false;
      }
    });

    // 进入沉浸式模式
    _enterImmersiveMode();

    // 加载书籍
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(readerProvider.notifier).loadBook(widget.bookId);
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    // 保存阅读进度
    ref.read(readerProvider.notifier).saveProgress(widget.bookId);
    // 恢复系统 UI
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  /// 获取当前阅读主题
  ReaderTheme _getReaderTheme(ReaderConfig config) {
    switch (config.themePreset) {
      case ReaderThemePreset.light:
        return ReaderTheme.light;
      case ReaderThemePreset.green:
        return ReaderTheme.green;
      case ReaderThemePreset.parchment:
        return ReaderTheme.parchment;
      case ReaderThemePreset.grayDark:
        return ReaderTheme.grayDark;
      case ReaderThemePreset.black:
        return ReaderTheme.black;
      case ReaderThemePreset.custom:
        return ReaderTheme(
          name: '自定义',
          backgroundColor: Color(config.backgroundColor),
          textColor: Color(config.textColor),
          secondaryColor: Color(config.textColor),
        );
    }
  }

  /// 进入沉浸式阅读模式
  void _enterImmersiveMode() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  /// 执行翻页动画
  Future<void> _animatePage(bool isForward) async {
    if (_isAnimating) return;
    _isAnimating = true;

    final notifier = ref.read(readerProvider.notifier);
    final state = ref.read(readerProvider);

    // 检查是否可以翻页
    if (isForward) {
      if (!state.hasNextChapter && state.currentChapterData == null) {
        _isAnimating = false;
        return;
      }
    } else {
      if (state.currentPage == 0 && !state.hasPreviousChapter) {
        _isAnimating = false;
        return;
      }
    }

    // 先更新状态
    if (isForward) {
      notifier.nextPage();
    } else {
      notifier.previousPage();
    }

    // 播放动画
    _animationController.forward(from: 0);
  }

  /// 处理点击事件
  void _handleTap(TapDownDetails details, Size screenSize) {
    final state = ref.read(readerProvider);
    final notifier = ref.read(readerProvider.notifier);

    // 如果菜单显示中，点击任意位置关闭菜单
    if (state.showMenu) {
      notifier.hideMenu();
      return;
    }

    final x = details.localPosition.dx;
    final width = screenSize.width;
    final centerLeft = width * 0.3;
    final centerRight = width * 0.7;

    if (x < centerLeft) {
      // 点击左侧区域：上一页
      _animatePage(false);
    } else if (x > centerRight) {
      // 点击右侧区域：下一页
      _animatePage(true);
    } else {
      // 点击中间区域：切换菜单
      notifier.toggleMenu();
    }
  }

  /// 添加书签
  Future<void> _addBookmark() async {
    final state = ref.read(readerProvider);
    final chapterTitle = state.currentChapterData?.title ?? '';

    final actions = ref.read(bookmarkActionsProvider);
    await actions.addBookmark(
      bookId: widget.bookId,
      chapterIndex: state.currentChapter,
      pageIndex: state.currentPage,
      selectedText: chapterTitle,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('已添加书签'),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(readerProvider);
    final config = state.config;
    final readerTheme = _getReaderTheme(config);
    final styleResolver = TextStyleResolver(config);
    final renderer = ContentRenderer(styleResolver: styleResolver);

    return Scaffold(
      backgroundColor: readerTheme.backgroundColor,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: _getSystemUiOverlayStyle(readerTheme),
        child: Stack(
          children: [
            // 主内容区域
            GestureDetector(
              onTapDown: (details) =>
                  _handleTap(details, MediaQuery.of(context).size),
              onHorizontalDragStart: (details) {
                _dragStartX = details.globalPosition.dx;
                _isDragging = true;
              },
              onHorizontalDragUpdate: (details) {
                _dragDelta = details.globalPosition.dx - _dragStartX;
              },
              onHorizontalDragEnd: (details) {
                if (!_isDragging) return;
                _isDragging = false;

                final threshold = MediaQuery.of(context).size.width * 0.2;
                if (_dragDelta < -threshold) {
                  // 左滑 -> 下一页
                  _animatePage(true);
                } else if (_dragDelta > threshold) {
                  // 右滑 -> 上一页
                  _animatePage(false);
                }
                _dragDelta = 0;
              },
              child: _buildContent(state, renderer, styleResolver, readerTheme),
            ),

            // 进度条（底部常驻）
            if (!state.showMenu)
              Positioned(
                left: 0,
                right: 0,
                bottom: MediaQuery.of(context).padding.bottom,
                child: ReaderProgressBar(state: state),
              ),

            // 菜单覆盖层
            if (state.showMenu)
              ReaderMenu(
                onBack: () => context.go('/bookshelf'),
                onToc: () {
                  // TODO: 打开目录
                },
                onSettings: () {
                  // TODO: 打开设置
                },
                onBookmark: _addBookmark,
                onPreviousChapter: () {
                  if (state.currentChapter > 0) {
                    ref.read(readerProvider.notifier).goToChapter(
                          state.currentChapter - 1,
                        );
                  }
                },
                onNextChapter: () {
                  if (state.currentChapter < state.totalChapters - 1) {
                    ref.read(readerProvider.notifier).goToChapter(
                          state.currentChapter + 1,
                        );
                  }
                },
              ),
          ],
        ),
      ),
    );
  }

  /// 构建阅读内容
  Widget _buildContent(
    ReaderState state,
    ContentRenderer renderer,
    TextStyleResolver styleResolver,
    ReaderTheme readerTheme,
  ) {
    // 加载中
    if (state.isLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: readerTheme.textColor,
        ),
      );
    }

    // 错误状态
    if (state.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline,
                size: 48,
                color: readerTheme.secondaryColor,
              ),
              const SizedBox(height: 16),
              Text(
                '加载失败',
                style: TextStyle(
                  fontSize: 18,
                  color: readerTheme.textColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                state.error!,
                style: TextStyle(
                  fontSize: 14,
                  color: readerTheme.secondaryColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton.tonal(
                onPressed: () =>
                    ref.read(readerProvider.notifier).loadBook(widget.bookId),
                child: const Text('重试'),
              ),
            ],
          ),
        ),
      );
    }

    // 无内容
    if (state.content == null || state.content!.chapters.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.menu_book_outlined,
                size: 64,
                color: readerTheme.secondaryColor,
              ),
              const SizedBox(height: 16),
              Text(
                '暂无内容',
                style: TextStyle(
                  fontSize: 18,
                  color: readerTheme.textColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '该书籍可能没有可阅读的内容',
                style: TextStyle(
                  fontSize: 14,
                  color: readerTheme.secondaryColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton.tonal(
                onPressed: () => context.pop(),
                child: const Text('返回书架'),
              ),
            ],
          ),
        ),
      );
    }

    // 渲染当前章节内容
    final chapter = state.currentChapterData!;
    final widgets = renderer.renderChapter(chapter);

    return SafeArea(
      child: SingleChildScrollView(
        padding: styleResolver.contentPadding.copyWith(
          bottom: 40, // 为底部进度条留空间
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: widgets,
        ),
      ),
    );
  }

  /// 根据阅读主题获取系统 UI 样式
  SystemUiOverlayStyle _getSystemUiOverlayStyle(ReaderTheme theme) {
    final brightness = theme.backgroundColor.computeLuminance() > 0.5
        ? Brightness.light
        : Brightness.dark;
    return SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: brightness,
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: brightness,
      statusBarBrightness: brightness == Brightness.light
          ? Brightness.dark
          : Brightness.light,
    );
  }
}
