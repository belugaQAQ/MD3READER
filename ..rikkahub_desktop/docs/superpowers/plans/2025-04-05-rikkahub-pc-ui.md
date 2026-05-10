# RikkaHub PC 端完整 UI 实现计划

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 实现与 RikkaHub Android 应用一致的 PC 端 UI，包括聊天界面、助手管理、设置页面

**Architecture:** 采用 Flutter + Riverpod 状态管理，Material Design 3 主题系统，响应式布局适配桌面端

**Tech Stack:** Flutter 3.16+, Riverpod, go_router, freezed, drift

---

## 文件结构

```
lib/
├── app.dart                          # 主应用入口
├── main.dart                         # 程序入口
├── core/
│   ├── router/
│   │   ├── app_router.dart           # 路由配置
│   │   └── route_names.dart          # 路由名称
│   ├── theme/
│   │   ├── app_theme.dart            # 主题配置
│   │   ├── colors.dart               # 颜色定义
│   │   └── typography.dart           # 字体定义
│   └── widgets/
│       ├── main_layout.dart          # 主布局（侧边栏+内容区）
│       └── error_page.dart           # 错误页面
├── features/
│   ├── chat/
│   │   ├── pages/
│   │   │   ├── chat_page.dart        # 聊天主页面
│   │   │   └── chat_list_page.dart   # 对话列表页
│   │   ├── widgets/
│   │   │   ├── chat_drawer.dart      # 侧边栏对话列表
│   │   │   ├── chat_input.dart       # 输入框组件
│   │   │   ├── chat_message.dart     # 消息组件
│   │   │   └── message_list.dart     # 消息列表
│   │   └── providers/
│   │       └── chat_provider.dart    # 聊天状态管理
│   ├── assistant/
│   │   ├── pages/
│   │   │   ├── assistant_page.dart   # 助手列表页
│   │   │   └── assistant_edit_page.dart # 助手编辑页
│   │   └── widgets/
│   │       └── assistant_card.dart   # 助手卡片
│   └── settings/
│       ├── pages/
│       │   ├── settings_page.dart    # 设置主页
│       │   ├── providers_settings_page.dart # 提供商设置
│       │   └── models_settings_page.dart    # 模型设置
│       └── widgets/
│           └── settings_tile.dart    # 设置项组件
└── data/
    ├── models/
    │   ├── conversation.dart         # 对话模型
    │   ├── message.dart              # 消息模型
    │   └── assistant.dart            # 助手模型
    └── providers/
        └── settings_provider.dart    # 设置状态
```

---

## Task 1: 主题系统

**Files:**
- Modify: `lib/core/theme/app_theme.dart`
- Modify: `lib/core/theme/colors.dart`

- [ ] **Step 1: 定义颜色方案**

```dart
// lib/core/theme/colors.dart
import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF6750A4);
  static const Color secondary = Color(0xFF625B71);
  static const Color tertiary = Color(0xFF7D5260);
  
  static ColorScheme lightColorScheme = ColorScheme.fromSeed(
    seedColor: primary,
    brightness: Brightness.light,
  );
  
  static ColorScheme darkColorScheme = ColorScheme.fromSeed(
    seedColor: primary,
    brightness: Brightness.dark,
  );
}
```

- [ ] **Step 2: 创建主题配置**

```dart
// lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: AppColors.lightColorScheme,
    appBarTheme: const AppBarTheme(centerTitle: false),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      elevation: 2,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: AppColors.darkColorScheme,
    appBarTheme: const AppBarTheme(centerTitle: false),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      elevation: 2,
    ),
  );
}
```

- [ ] **Step 3: 验证主题**

运行: `flutter analyze lib/core/theme/`
预期: 无错误

---

## Task 2: 主布局

**Files:**
- Create: `lib/core/widgets/main_layout.dart`
- Modify: `lib/app.dart`

- [ ] **Step 1: 创建主布局组件**

```dart
// lib/core/widgets/main_layout.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainLayout extends StatefulWidget {
  final Widget child;
  
  const MainLayout({super.key, required this.child});
  
  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;
  
  void _onDestinationSelected(int index) {
    setState(() => _selectedIndex = index);
    switch (index) {
      case 0:
        context.go('/chat');
        break;
      case 1:
        context.go('/assistant');
        break;
      case 2:
        context.go('/settings');
        break;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _onDestinationSelected,
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.chat_outlined),
                selectedIcon: Icon(Icons.chat),
                label: Text('聊天'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.smart_toy_outlined),
                selectedIcon: Icon(Icons.smart_toy),
                label: Text('助手'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: Text('设置'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: widget.child),
        ],
      ),
    );
  }
}
```

- [ ] **Step 2: 更新 app.dart**

```dart
// lib/app.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

class RikkaHubApp extends ConsumerWidget {
  const RikkaHubApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    
    return MaterialApp.router(
      title: 'RikkaHub',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
```

- [ ] **Step 3: 验证布局**

运行: `flutter analyze lib/core/widgets/main_layout.dart`
预期: 无错误

---

## Task 3: 聊天页面布局

**Files:**
- Create: `lib/features/chat/pages/chat_page.dart`
- Create: `lib/features/chat/widgets/chat_drawer.dart`
- Create: `lib/features/chat/widgets/chat_input.dart`
- Create: `lib/features/chat/widgets/message_list.dart`

- [ ] **Step 1: 创建聊天页面骨架**

```dart
// lib/features/chat/pages/chat_page.dart
import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  final String? conversationId;
  
  const ChatPage({super.key, this.conversationId});
  
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('新对话'),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: Row(
        children: [
          // 侧边栏对话列表（大屏幕显示）
          if (MediaQuery.of(context).size.width >= 1100)
            SizedBox(
              width: 280,
              child: _buildDrawerList(),
            ),
          // 主聊天区域
          Expanded(
            child: Column(
              children: [
                // 消息列表
                const Expanded(child: MessageList()),
                // 输入框
                ChatInput(onSend: _handleSend),
              ],
            ),
          ),
        ],
      ),
      drawer: MediaQuery.of(context).size.width < 1100
          ? Drawer(child: _buildDrawerList())
          : null,
    );
  }
  
  Widget _buildDrawerList() {
    return const ChatDrawer();
  }
  
  void _handleSend(String text) {
    // TODO: 发送消息
  }
}
```

- [ ] **Step 2: 创建侧边栏组件**

```dart
// lib/features/chat/widgets/chat_drawer.dart
import 'package:flutter/material.dart';

class ChatDrawer extends StatelessWidget {
  const ChatDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('对话'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // 新建对话
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.chat)),
            title: Text('对话 ${index + 1}'),
            subtitle: const Text('最后消息预览...'),
            onTap: () {
              // 选择对话
            },
          );
        },
      ),
    );
  }
}
```

- [ ] **Step 3: 创建输入框组件**

```dart
// lib/features/chat/widgets/chat_input.dart
import 'package:flutter/material.dart';

class ChatInput extends StatefulWidget {
  final void Function(String text) onSend;
  
  const ChatInput({super.key, required this.onSend});

  @override
  State<ChatInput> createState() => _ChatInputState();
}

class _ChatInputState extends State<ChatInput> {
  final _controller = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).dividerColor,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                maxLines: 5,
                minLines: 1,
                decoration: InputDecoration(
                  hintText: '输入消息...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                onSubmitted: _handleSubmit,
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              icon: _isLoading 
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.send),
              onPressed: () => _handleSubmit(_controller.text),
            ),
          ],
        ),
      ),
    );
  }

  void _handleSubmit(String text) {
    if (text.trim().isEmpty) return;
    widget.onSend(text.trim());
    _controller.clear();
  }
}
```

- [ ] **Step 4: 创建消息列表组件**

```dart
// lib/features/chat/widgets/message_list.dart
import 'package:flutter/material.dart';

class MessageList extends StatelessWidget {
  const MessageList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 10,
      itemBuilder: (context, index) {
        final isUser = index % 2 == 0;
        return Align(
          alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            padding: const EdgeInsets.all(12),
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.7,
            ),
            decoration: BoxDecoration(
              color: isUser
                  ? Theme.of(context).colorScheme.primaryContainer
                  : Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              isUser ? '用户消息内容' : 'AI 回复内容',
              style: TextStyle(
                color: isUser
                    ? Theme.of(context).colorScheme.onPrimaryContainer
                    : Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        );
      },
    );
  }
}
```

- [ ] **Step 5: 验证聊天页面**

运行: `flutter analyze lib/features/chat/`
预期: 无错误

---

## Task 4: 助手页面

**Files:**
- Create: `lib/features/assistant/pages/assistant_page.dart`
- Create: `lib/features/assistant/widgets/assistant_card.dart`

- [ ] **Step 1: 创建助手列表页面**

```dart
// lib/features/assistant/pages/assistant_page.dart
import 'package:flutter/material.dart';

class AssistantPage extends StatelessWidget {
  const AssistantPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('助手'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // 创建新助手
            },
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 300,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.2,
        ),
        itemCount: 6,
        itemBuilder: (context, index) {
          return AssistantCard(
            name: '助手 ${index + 1}',
            description: '助手描述信息',
            onTap: () {
              // 选择助手
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('创建助手'),
        onPressed: () {
          // 创建助手
        },
      ),
    );
  }
}
```

- [ ] **Step 2: 创建助手卡片组件**

```dart
// lib/features/assistant/widgets/assistant_card.dart
import 'package:flutter/material.dart';

class AssistantCard extends StatelessWidget {
  final String name;
  final String description;
  final VoidCallback onTap;
  
  const AssistantCard({
    super.key,
    required this.name,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: Icon(
                  Icons.smart_toy,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    iconSize: 20,
                    onPressed: () {
                      // 编辑助手
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    iconSize: 20,
                    onPressed: () {
                      // 删除助手
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

- [ ] **Step 3: 验证助手页面**

运行: `flutter analyze lib/features/assistant/`
预期: 无错误

---

## Task 5: 设置页面

**Files:**
- Create: `lib/features/settings/pages/settings_page.dart`
- Create: `lib/features/settings/pages/providers_settings_page.dart`

- [ ] **Step 1: 创建设置主页面**

```dart
// lib/features/settings/pages/settings_page.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('设置'),
      ),
      body: ListView(
        children: [
          _buildSection(
            context,
            'AI 配置',
            [
              _SettingsTile(
                icon: Icons.dns_outlined,
                title: '提供商设置',
                subtitle: '配置 AI 服务提供商',
                onTap: () => context.push('/settings/providers'),
              ),
              _SettingsTile(
                icon: Icons.model_training_outlined,
                title: '模型设置',
                subtitle: '选择默认模型',
                onTap: () => context.push('/settings/models'),
              ),
            ],
          ),
          _buildSection(
            context,
            '应用设置',
            [
              _SettingsTile(
                icon: Icons.palette_outlined,
                title: '外观',
                subtitle: '主题和颜色',
                onTap: () {},
              ),
              _SettingsTile(
                icon: Icons.language_outlined,
                title: '语言',
                subtitle: '简体中文',
                onTap: () {},
              ),
            ],
          ),
          _buildSection(
            context,
            '数据',
            [
              _SettingsTile(
                icon: Icons.backup_outlined,
                title: '备份与恢复',
                subtitle: '导出/导入数据',
                onTap: () {},
              ),
              _SettingsTile(
                icon: Icons.delete_outline,
                title: '清除数据',
                subtitle: '清除所有对话和设置',
                onTap: () {},
              ),
            ],
          ),
          _buildSection(
            context,
            '关于',
            [
              _SettingsTile(
                icon: Icons.info_outline,
                title: '关于 RikkaHub',
                subtitle: '版本 1.0.0',
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> tiles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        ...tiles,
        const Divider(),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
```

- [ ] **Step 2: 创建提供商设置页面**

```dart
// lib/features/settings/pages/providers_settings_page.dart
import 'package:flutter/material.dart';

class ProvidersSettingsPage extends StatefulWidget {
  const ProvidersSettingsPage({super.key});

  @override
  State<ProvidersSettingsPage> createState() => _ProvidersSettingsPageState();
}

class _ProvidersSettingsPageState extends State<ProvidersSettingsPage> {
  final _providers = [
    {'name': 'OpenAI', 'enabled': true},
    {'name': 'Anthropic', 'enabled': false},
    {'name': 'Google AI', 'enabled': false},
    {'name': '自定义', 'enabled': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('提供商设置'),
      ),
      body: ListView.builder(
        itemCount: _providers.length,
        itemBuilder: (context, index) {
          final provider = _providers[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(provider['name']!.toString()[0]),
              ),
              title: Text(provider['name']!.toString()),
              trailing: Switch(
                value: provider['enabled'] as bool,
                onChanged: (value) {
                  setState(() {
                    _providers[index]['enabled'] = value;
                  });
                },
              ),
              onTap: () {
                // 编辑提供商配置
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          // 添加新提供商
        },
      ),
    );
  }
}
```

- [ ] **Step 3: 验证设置页面**

运行: `flutter analyze lib/features/settings/`
预期: 无错误

---

## Task 6: 路由配置

**Files:**
- Modify: `lib/core/router/app_router.dart`
- Modify: `lib/core/router/route_names.dart`

- [ ] **Step 1: 更新路由名称**

```dart
// lib/core/router/route_names.dart
class AppRoutes {
  static const String chat = '/chat';
  static const String chatNew = '/chat/new';
  static const String chatDetail = '/chat/:id';
  static const String assistant = '/assistant';
  static const String assistantDetail = '/assistant/:id';
  static const String settings = '/settings';
  static const String settingsProviders = '/settings/providers';
  static const String settingsModels = '/settings/models';
}
```

- [ ] **Step 2: 更新路由配置**

```dart
// lib/core/router/app_router.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'route_names.dart';
import '../widgets/main_layout.dart';
import '../../features/chat/pages/chat_page.dart';
import '../../features/assistant/pages/assistant_page.dart';
import '../../features/settings/pages/settings_page.dart';
import '../../features/settings/pages/providers_settings_page.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.chat,
    debugLogDiagnostics: true,
    routes: [
      ShellRoute(
        builder: (context, state, child) => MainLayout(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.chat,
            builder: (context, state) => const ChatPage(),
          ),
          GoRoute(
            path: AppRoutes.assistant,
            builder: (context, state) => const AssistantPage(),
          ),
          GoRoute(
            path: AppRoutes.settings,
            builder: (context, state) => const SettingsPage(),
            routes: [
              GoRoute(
                path: 'providers',
                builder: (context, state) => const ProvidersSettingsPage(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('页面未找到: ${state.error}'),
      ),
    ),
  );
});
```

- [ ] **Step 3: 验证路由**

运行: `flutter analyze lib/core/router/`
预期: 无错误

---

## Task 7: 构建验证

- [ ] **Step 1: 运行完整分析**

```bash
cd f:\rikkahub-master\flutter_desktop\rikkahub_desktop
flutter analyze
```

预期: 无错误

- [ ] **Step 2: 构建 Windows 版本**

```powershell
flutter build windows --release
```

预期: 构建成功

- [ ] **Step 3: 运行应用验证**

运行: `build\windows\x64\runner\Release\rikkahub_desktop.exe`
预期: 应用启动，显示完整 UI
