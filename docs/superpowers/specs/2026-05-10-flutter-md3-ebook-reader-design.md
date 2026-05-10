# Flutter MD3 电子书阅读器 — 设计文档

**日期**: 2026-05-10  
**项目**: 基于 Flutter 的 Material Design 3 本地电子书阅读工具  
**目标平台**: Windows / Linux / macOS / Android / iOS（桌面优先）

---

## 1. 项目定位

本地电子书阅读器，聚焦核心阅读体验。支持 EPUB/TXT/MOBI(AZW3) 格式，提供深度自定义的阅读界面。架构上预留在线书源、RSS、TTS 等功能的扩展空间。

### 1.1 核心需求

- **格式支持**: EPUB（核心）、TXT、MOBI/AZW3
- **平台**: 桌面优先（Windows/Linux/macOS），适配移动端（Android/iOS）
- **阅读体验**: 深度自定义 — 6种翻页动画、字体/行距/段距/背景全可调、净化替换、简繁转换
- **数据管理**: 本地存储 + WebDAV 备份/恢复
- **国际化**: 当前中文，架构预留 i18n 扩展（中英双语）

### 1.2 不在范围

- 在线书源系统（预留接口）
- RSS 订阅
- 漫画阅读
- 有声书/TTS 朗读
- PDF 格式
- 云端实时同步

---

## 2. 技术选型

| 领域 | 方案 | 包 |
|------|------|-----|
| 框架 | Flutter 3.x + Dart | SDK: >=3.10.0 |
| 状态管理 | Riverpod | flutter_riverpod ^2.4.9 |
| 路由 | GoRouter | go_router ^13.0.0 |
| 数据库 | Drift (SQLite ORM) | drift ^2.14.1, sqlite3_flutter_libs |
| 数据模型 | Freezed | freezed + json_serializable |
| 主题 | Material Design 3 | useMaterial3: true, ColorScheme.fromSeed() |
| EPUB 解析 | epubx | epubx ^4.0.0 |
| HTML 渲染 | flutter_widget_from_html | flutter_widget_from_html ^0.15.0 |
| MOBI 解析 | 自建或 mobi | 基于 Dart 移植 |
| 窗口管理 | window_manager | window_manager ^0.3.7 |
| WebDAV | webdav_client | webdav_client ^1.2.0 |
| 文件选择 | file_picker | file_picker ^6.1.1 |
| 偏好存储 | shared_preferences | shared_preferences ^2.2.2 |
| 路径 | path_provider | path_provider ^2.1.1 |
| 国际化 | flutter_localizations + intl | intl ^0.20.2 |

---

## 3. 系统架构

### 3.1 架构模式

Feature-First 分层架构，参照 RikkaHub Desktop：

```
UI (Features) → Riverpod Providers → Services → Repositories → DataSources (Drift/SharedPreferences/FileSystem)
```

### 3.2 目录结构

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/          # 常量定义（API、应用、存储）
│   ├── extensions/         # Dart/Flutter 扩展方法
│   ├── router/             # GoRouter 路由配置
│   │   ├── app_router.dart
│   │   └── route_names.dart
│   ├── theme/              # MD3 主题系统
│   │   ├── app_theme.dart
│   │   ├── colors.dart
│   │   ├── text_styles.dart
│   │   └── responsive_layout.dart
│   ├── utils/              # 工具类（错误处理、格式化、日志、校验）
│   └── widgets/            # 通用组件
│       ├── adaptive_scaffold.dart
│       ├── card_group.dart
│       ├── error_page.dart
│       └── slide_transition_page.dart
├── data/
│   ├── datasources/
│   │   ├── local/database/ # Drift 数据库定义 + DAO
│   │   └── local/prefs/    # SharedPreferences 封装
│   ├── models/             # Freezed 数据模型
│   ├── providers/          # 全局 Riverpod Provider
│   └── repositories/       # 仓储接口 + 实现
├── features/
│   ├── bookshelf/          # 书架
│   │   ├── pages/
│   │   ├── providers/
│   │   └── widgets/
│   ├── reader/             # 阅读器（核心）
│   │   ├── pages/
│   │   ├── providers/
│   │   ├── widgets/
│   │   └── engine/         # 阅读引擎
│   │       ├── epub_parser.dart
│   │       ├── txt_parser.dart
│   │       ├── mobi_parser.dart
│   │       ├── page_calculator.dart
│   │       ├── content_renderer.dart
│   │       ├── content_filter.dart
│   │       ├── text_style_resolver.dart
│   │       ├── page_animations/
│   │       │   ├── page_animation.dart      # 抽象基类
│   │       │   ├── simulation_animation.dart # 仿真翻页
│   │       │   ├── cover_animation.dart      # 覆盖翻页
│   │       │   ├── slide_animation.dart      # 滑动翻页
│   │       │   ├── scroll_animation.dart     # 滚动模式
│   │       │   ├── fade_animation.dart       # 淡入淡出
│   │       │   └── none_animation.dart       # 无动画
│   │       └── models/
│   │           ├── book_content.dart
│   │           ├── chapter.dart
│   │           ├── content_block.dart
│   │           └── reader_theme.dart
│   ├── library/            # 书库（本地文件浏览与导入）
│   │   ├── pages/
│   │   ├── providers/
│   │   └── widgets/
│   ├── search/             # 搜索
│   │   ├── pages/
│   │   ├── providers/
│   │   └── widgets/
│   ├── bookmark/           # 书签管理
│   │   ├── pages/
│   │   ├── providers/
│   │   └── widgets/
│   ├── settings/           # 设置
│   │   ├── pages/
│   │   ├── providers/
│   │   └── widgets/
│   └── sync/               # WebDAV 同步
│       ├── pages/
│       ├── providers/
│       └── services/
└── services/               # 跨功能服务
    ├── import/             # 书籍导入服务
    └── webdav/             # WebDAV 客户端封装
```

---

## 4. 页面与导航

### 4.1 路由结构

```
/                           → HomeShell (AdaptiveScaffold)
  /bookshelf               → 书架页 (默认)
  /library                 → 书库页 (本地文件浏览)
  /search                  → 搜索页
  /settings                → 设置页
/book/:id                  → 书籍详情页
/reader/:id                → 阅读器页 (全屏沉浸式，独立于 Shell)
/bookmarks                 → 书签管理页
/sync                      → WebDAV 同步页
```

### 4.2 四个主导航页面

| 页面 | 图标 | 功能 |
|------|------|------|
| 书架 | 📖 | 收藏书籍网格/列表视图，分组管理，最近阅读 |
| 书库 | 📁 | 本地文件浏览，导入书籍(EPUB/TXT/MOBI) |
| 搜索 | 🔍 | 书名/作者搜索，全文搜索 |
| 设置 | ⚙️ | 阅读设置、主题、备份同步、关于 |

### 4.3 响应式布局

| 断点 | 宽度 | 导航模式 | 书架列数 | 侧边栏 |
|------|------|---------|---------|--------|
| Mobile | < 600px | 底部 NavigationBar | 3 列 | Drawer |
| Tablet | 600-1200px | NavigationRail | 4-5 列 | 可折叠 |
| Desktop | ≥ 1200px | NavigationRail + 常驻侧边栏 | 6+ 列 | 常驻 |

### 4.4 阅读器页面

阅读器是独立全屏页面，不嵌在导航 Shell 内：
- 无系统导航栏，完全沉浸式
- 点击屏幕中央弹出阅读菜单
- 顶部：返回按钮、书名、章节名
- 底部：进度条、章节信息、时间/电量
- 桌面端：左侧可展开目录侧边栏

---

## 5. 阅读引擎

### 5.1 四层流水线架构

```
格式解析层 → 统一内容模型 → 排版引擎 → 翻页动画层
```

#### 第一层：格式解析层 (Parsers)

三种解析器统一输出 `BookContent`：

- **EpubParser**: 使用 epubx 解压 EPUB → 提取 HTML+CSS+图片 → 转为 BookContent
- **TxtParser**: 编码检测(UTF-8/GBK/GB2312) → 正则章节拆分 → BookContent
- **MobiParser**: MOBI 解包 → HTML 提取 → BookContent

#### 第二层：统一内容模型 (BookContent)

```dart
@freezed
class BookContent with _$BookContent {
  const factory BookContent({
    required String title,
    required String author,
    String? coverPath,
    required List<Chapter> chapters,
    required List<TocItem> toc,
  }) = _BookContent;
}

@freezed
class Chapter with _$Chapter {
  const factory Chapter({
    required String title,
    required int index,
    required List<ContentBlock> contentBlocks,
  }) = _Chapter;
}

@freezed
class ContentBlock with _$ContentBlock {
  const factory ContentBlock.text(String content) = TextBlock;
  const factory ContentBlock.image(String path, String? alt) = ImageBlock;
  const factory ContentBlock.htmlFragment(String html) = HtmlFragmentBlock;
}
```

#### 第三层：排版引擎 (Layout Engine)

- **TextStyleResolver**: 根据阅读设置动态生成 TextStyle（字体/字号/行距/段距/加粗）
- **ContentRenderer**: ContentBlock → Flutter Widget（TextBlock→RichText, ImageBlock→Image, HtmlFragment→flutter_widget_from_html）
- **ContentFilter**: 净化替换管道，解析后、渲染前执行正则替换
- **PageCalculator**: 使用 LayoutBuilder + 自定义 RenderBox 预计算分页

#### 第四层：翻页动画层 (Page Animations)

`PageAnimation` 抽象基类，6种实现：

| 动画 | 描述 | 实现方式 |
|------|------|---------|
| Simulation | 仿真翻页 | CustomPainter + 手势追踪 + 阴影/弯曲效果 |
| Cover | 覆盖翻页 | AnimatedBuilder + SlideTransition |
| Slide | 滑动翻页 | PageView 式水平滑动 |
| Scroll | 滚动模式 | CustomScrollView + Sliver 按需渲染 |
| Fade | 淡入淡出 | AnimatedOpacity 交叉淡入 |
| None | 无动画 | 直接切换 |

### 5.2 分页策略

- **翻页模式**: 打开章节时预计算全部页面，前后章节后台预加载（内存换速度）
- **滚动模式**: CustomScrollView + Sliver 按需渲染，章节间自动插入分隔，内存占用低

### 5.3 深度自定义项

| 类别 | 可调项 | 实现方式 |
|------|--------|---------|
| 字体 | 字体族、字号(12-36)、加粗、斜体 | TextStyleResolver 动态生成 |
| 排版 | 行距(1.0-3.0)、段距、缩进、对齐 | ContentRenderer strutStyle + padding |
| 主题 | 背景色/图片、文字色、6种预设+自定义 | ReaderTheme 配置对象 |
| 翻页 | 6种动画模式、动画速度 | PageAnimation 子类切换 |
| 净化 | 正则替换规则、广告过滤 | ContentFilter 管道 |
| 其他 | 简繁转换、音量键翻页、屏幕方向锁定 | 各独立 Service |

---

## 6. 数据层

### 6.1 数据库表 (Drift/SQLite)

#### Books（书籍元数据）

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Int (PK, auto) | 自增主键 |
| title | Text | 书名 |
| author | Text | 作者 |
| coverPath | Text? | 封面路径 |
| filePath | Text (unique) | 文件路径（唯一） |
| fileSize | Int | 文件大小(bytes) |
| format | Text | 格式: epub/txt/mobi |
| encoding | Text? | 文本编码 |
| groupId | Int? | 分组ID → BookGroups |
| lastReadAt | DateTime? | 最后阅读时间 |
| addedAt | DateTime | 添加时间 |
| sortIndex | Int | 排序序号 |
| isDeleted | Bool | 软删除标记 |

#### BookGroups（书架分组）

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Int (PK) | 主键 |
| name | Text | 分组名 |
| sortIndex | Int | 排序序号 |
| coverIds | Text | 封面书籍ID列表(JSON) |

#### ReadingProgress（阅读进度，与 Books 1:1）

| 字段 | 类型 | 说明 |
|------|------|------|
| bookId | Int (PK → Books) | 书籍ID |
| chapterIndex | Int | 当前章节索引 |
| pageIndex | Int | 当前页索引 |
| progress | Real | 进度(0.0-1.0) |
| charOffset | Int | 字符偏移量 |
| updatedAt | DateTime | 更新时间 |

#### Bookmarks（书签/笔记）

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Int (PK) | 主键 |
| bookId | Int → Books | 书籍ID |
| chapterIndex | Int | 章节索引 |
| pageIndex | Int | 页索引 |
| charOffset | Int | 字符偏移 |
| selectedText | Text | 选中文本 |
| note | Text? | 笔记 |
| createdAt | DateTime | 创建时间 |

#### ReplaceRules（净化替换规则）

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Int (PK) | 主键 |
| name | Text | 规则名 |
| pattern | Text | 正则表达式 |
| replacement | Text | 替换文本 |
| isEnabled | Bool | 是否启用 |
| scope | Text? | 适用范围(书名正则) |
| sortIndex | Int | 排序序号 |

#### ReadRecords（阅读记录统计）

| 字段 | 类型 | 说明 |
|------|------|------|
| id | Int (PK) | 主键 |
| bookId | Int → Books | 书籍ID |
| date | Text | 日期(YYYY-MM-DD) |
| durationSeconds | Int | 阅读时长(秒) |
| startChapter | Int | 起始章节 |
| endChapter | Int | 结束章节 |

### 6.2 三层存储策略

| 层 | 技术 | 存储内容 |
|----|------|---------|
| 结构化数据 | Drift (SQLite) | 书籍、进度、书签、规则、记录、分组 |
| 键值偏好 | SharedPreferences | 主题模式/种子色、字体/字号/行距、翻页动画、阅读背景、窗口位置/大小、WebDAV配置 |
| 远程备份 | WebDAV | 书架数据JSON、阅读进度、书签/笔记、阅读设置、替换规则（手动触发） |

### 6.3 WebDAV 同步流程

**备份**: 用户点击 → 收集本地数据为JSON → 上传到WebDAV → 完成  
**恢复**: 用户点击 → 从WebDAV下载JSON → 合并/覆盖本地数据 → 完成

---

## 7. MD3 主题系统

参照 RikkaHub Desktop 的 MD3 实现：

- `useMaterial3: true` 全局启用
- `ColorScheme.fromSeed(seedColor)` 从种子色生成完整色板
- 支持 light/dark 两套主题，ThemeMode.system 跟随系统
- UI 中全部使用 colorScheme 语义角色，不硬编码颜色
- MD3 Type Scale 排版规范（displayLarge → labelSmall）
- 零阴影卡片 (elevation: 0) + 大圆角 (16px)
- 表面容器层级: surfaceContainerLow/Medium/High/Highest

### 7.1 阅读器主题

6种预设阅读主题 + 自定义：

| 主题 | 背景色 | 文字色 |
|------|--------|--------|
| 日间白 | #FFFFFF | #1C1B1F |
| 护眼绿 | #C7EDCC | #333333 |
| 羊皮纸 | #F5EFDB | #5B4636 |
| 夜间灰 | #2B2B2B | #AAAAAA |
| 暗夜黑 | #000000 | #888888 |
| 自定义 | 用户选择 | 用户选择 |

---

## 8. 桌面端适配

参照 RikkaHub Desktop：

- **窗口管理**: window_manager，最小800x600，默认1200x800，窗口状态保存/恢复
- **快捷键**: Ctrl+O 导入、Ctrl+F 搜索、Ctrl+, 设置、F11 全屏、Ctrl+=/- 缩放、左右方向键翻页
- **鼠标交互**: 右键上下文菜单、滚轮翻页/缩放
- **三断点响应式**: AdaptiveScaffold 自动切换布局

---

## 9. 扩展预留

以下功能当前不在范围内，但架构上预留接口：

- **在线书源**: BookSource 抽象接口，Parser 层可扩展网络解析器
- **RSS 订阅**: 独立 feature 模块，与书架并列
- **TTS 朗读**: TtsService 抽象接口，阅读器可接入
- **PDF 支持**: 新增 PdfParser 实现 ContentBlock 转换
- **云端实时同步**: Repository 层可替换为远程实现
