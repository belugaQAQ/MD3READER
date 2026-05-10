import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/card_group.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('设置')),
      body: ListView(
        children: [
          const SizedBox(height: 8),
          CardGroup(
            title: '阅读',
            children: [
              ListTile(
                leading: const Icon(Icons.text_fields),
                title: const Text('阅读设置'),
                subtitle: const Text('字体大小、行距、翻页动画'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/settings/reader'),
              ),
            ],
          ),
          CardGroup(
            title: '外观',
            children: [
              ListTile(
                leading: const Icon(Icons.palette),
                title: const Text('主题设置'),
                subtitle: const Text('主题模式、主题色'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/settings/theme'),
              ),
            ],
          ),
          CardGroup(
            title: '数据',
            children: [
              ListTile(
                leading: const Icon(Icons.bookmark),
                title: const Text('书签管理'),
                subtitle: const Text('查看和管理所有书签'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/bookmarks'),
              ),
              ListTile(
                leading: const Icon(Icons.cloud),
                title: const Text('WebDAV 同步'),
                subtitle: const Text('备份与恢复'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/settings/sync'),
              ),
            ],
          ),
          CardGroup(
            title: '关于',
            children: [
              const ListTile(
                leading: Icon(Icons.info),
                title: Text('版本'),
                subtitle: Text('1.0.0'),
              ),
              ListTile(
                leading: const Icon(Icons.source),
                title: const Text('开源许可'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  showLicensePage(
                    context: context,
                    applicationName: '阅读器',
                    applicationVersion: '1.0.0',
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
