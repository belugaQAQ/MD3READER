import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/route_names.dart';
import '../../../core/widgets/card_group.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text('设置'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => context.pop(),
            ),
            floating: true,
            snap: true,
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 8),
                CardGroup(
                  title: '通用设置',
                  items: [
                    CardGroupItem(
                      leading: Icons.brightness_6,
                      title: '外观',
                      subtitle: '主题、字体、显示设置',
                      onTap: () => context.push(AppRoutes.settingsGeneral),
                    ),
                    CardGroupItem(
                      leading: Icons.smart_toy_outlined,
                      title: '助手',
                      subtitle: '管理助手配置',
                      onTap: () => context.push(AppRoutes.settingsAssistants),
                    ),
                    CardGroupItem(
                      leading: Icons.extension_outlined,
                      title: '拓展',
                      subtitle: '管理拓展功能',
                      onTap: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                CardGroup(
                  title: '模型与服务',
                  items: [
                    CardGroupItem(
                      leading: Icons.auto_awesome,
                      title: '默认模型',
                      subtitle: '设置默认AI模型',
                      onTap: () => context.push(AppRoutes.settingsModels),
                    ),
                    CardGroupItem(
                      leading: Icons.dns_outlined,
                      title: '服务提供商',
                      subtitle: '管理AI服务提供商',
                      onTap: () => context.push(AppRoutes.settingsProviders),
                    ),
                    CardGroupItem(
                      leading: Icons.search,
                      title: '搜索服务',
                      subtitle: '搜索引擎设置',
                      onTap: () => context.push(AppRoutes.settingsSearch),
                    ),
                    CardGroupItem(
                      leading: Icons.record_voice_over_outlined,
                      title: 'TTS服务',
                      subtitle: '文字转语音配置',
                      onTap: () => context.push(AppRoutes.settingsTts),
                    ),
                    CardGroupItem(
                      leading: Icons.hub_outlined,
                      title: 'MCP服务器',
                      subtitle: '模型上下文协议设置',
                      onTap: () => context.push(AppRoutes.settingsMcp),
                    ),
                    CardGroupItem(
                      leading: Icons.language,
                      title: 'Web服务器',
                      subtitle: '内嵌Web服务器配置',
                      onTap: () => context.push(AppRoutes.settingsWebServer),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                CardGroup(
                  title: '数据设置',
                  items: [
                    CardGroupItem(
                      leading: Icons.backup_outlined,
                      title: '备份与恢复',
                      subtitle: '数据备份管理',
                      onTap: () => context.push(AppRoutes.settingsBackup),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                CardGroup(
                  title: '关于',
                  items: [
                    CardGroupItem(
                      leading: Icons.info_outline,
                      title: '关于',
                      subtitle: '应用信息',
                      onTap: () => context.push(AppRoutes.settingsAbout),
                    ),
                    CardGroupItem(
                      leading: Icons.book_outlined,
                      title: '文档',
                      subtitle: '查看帮助文档',
                      onTap: () {},
                    ),
                    CardGroupItem(
                      leading: Icons.favorite_outline,
                      title: '捐赠',
                      subtitle: '支持开发者',
                      onTap: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
