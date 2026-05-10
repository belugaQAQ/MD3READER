import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/provider_setting.dart';
import '../../../data/providers/providers.dart';

final providerListProvider = FutureProvider<List<ProviderSetting>>((ref) async {
  final repo = ref.watch(providerSettingRepositoryProvider);
  return repo.getAllProviderSettings();
});

class ProvidersSettingsPage extends ConsumerStatefulWidget {
  const ProvidersSettingsPage({super.key});

  @override
  ConsumerState<ProvidersSettingsPage> createState() => _ProvidersSettingsPageState();
}

class _ProvidersSettingsPageState extends ConsumerState<ProvidersSettingsPage> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final providersAsync = ref.watch(providerListProvider);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text('服务提供商'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => context.pop(),
            ),
            floating: true,
            snap: true,
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: '搜索供应商...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.cancel),
                            onPressed: () => setState(() => _searchQuery = ''),
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    filled: true,
                    fillColor: colorScheme.surfaceContainerHighest,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                      borderSide: BorderSide(color: colorScheme.primary),
                    ),
                  ),
                ),
              ),
            ),
          ),
          providersAsync.when(
            data: (providers) {
              if (providers.isEmpty) {
                return SliverToBoxAdapter(
                  child: _buildEmptyState(context),
                );
              }
              final filteredProviders = _searchQuery.isEmpty
                  ? providers
                  : providers.where((p) => p.name.toLowerCase().contains(_searchQuery.toLowerCase())).toList();

              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 400,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.8,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final provider = filteredProviders[index];
                      return _ProviderCard(
                        provider: provider,
                        onTap: () => context.push('/settings/providers/${provider.id}'),
                      );
                    },
                    childCount: filteredProviders.length,
                  ),
                ),
              );
            },
            loading: () => const SliverToBoxAdapter(
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, st) => SliverToBoxAdapter(
              child: Center(child: Text('加载失败: $e')),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddProviderDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('添加提供商'),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Icon(
              Icons.cloud_off_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              '暂无配置的提供商',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              '点击下方按钮添加您的第一个AI服务提供商',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddProviderDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => _AddProviderDialog(
        onSave: (provider) async {
          final repo = ref.read(providerSettingRepositoryProvider);
          await repo.insertProviderSetting(provider);
          ref.invalidate(providerListProvider);
          if (context.mounted) {
            Navigator.of(context).pop();
            context.push('/settings/providers/${provider.id}');
          }
        },
      ),
    );
  }
}

class _ProviderCard extends StatelessWidget {
  final ProviderSetting provider;
  final VoidCallback onTap;

  const _ProviderCard({
    required this.provider,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: provider.isEnabled
          ? colorScheme.surfaceContainerHigh
          : colorScheme.errorContainer.withValues(alpha: 0.3),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        provider.name.isNotEmpty ? provider.name[0].toUpperCase() : '?',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.drag_handle_rounded,
                    color: colorScheme.outline.withValues(alpha: 0.5),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                provider.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                _getProviderDescription(provider),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colorScheme.outline,
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  _StatusTag(isEnabled: provider.isEnabled),
                  _ModelCountTag(count: provider.models.length),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getProviderDescription(ProviderSetting provider) {
    String typeStr;
    switch (provider.type) {
      case ProviderType.openai:
        typeStr = 'OpenAI Compatible API';
        break;
      case ProviderType.anthropic:
        typeStr = 'Anthropic Claude API';
        break;
      case ProviderType.google:
        typeStr = 'Google Gemini API';
        break;
      case ProviderType.custom:
        typeStr = 'Custom API Endpoint';
        break;
    }
    return '$typeStr • ${provider.baseUrl}';
  }
}

class _StatusTag extends StatelessWidget {
  final bool isEnabled;

  const _StatusTag({required this.isEnabled});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = isEnabled ? colorScheme.primaryContainer : colorScheme.errorContainer;
    final textColor = isEnabled ? colorScheme.onPrimaryContainer : colorScheme.onErrorContainer;
    final label = isEnabled ? '已启用' : '未启用';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}

class _ModelCountTag extends StatelessWidget {
  final int count;

  const _ModelCountTag({required this.count});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '$count 个模型',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: colorScheme.onSecondaryContainer,
        ),
      ),
    );
  }
}

class _AddProviderDialog extends StatefulWidget {
  final Future<void> Function(ProviderSetting) onSave;

  const _AddProviderDialog({required this.onSave});

  @override
  State<_AddProviderDialog> createState() => _AddProviderDialogState();
}

class _AddProviderDialogState extends State<_AddProviderDialog> {
  ProviderType _selectedType = ProviderType.openai;
  final _nameController = TextEditingController();
  final _apiKeyController = TextEditingController();
  final _baseUrlController = TextEditingController();
  bool _isEnabled = true;
  bool _obscureApiKey = true;

  @override
  void initState() {
    super.initState();
    _updateBaseUrlForType(_selectedType);
    _nameController.text = _getProviderDefaultName(_selectedType);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _apiKeyController.dispose();
    _baseUrlController.dispose();
    super.dispose();
  }

  void _updateBaseUrlForType(ProviderType type) {
    switch (type) {
      case ProviderType.openai:
        _baseUrlController.text = 'https://api.openai.com/v1';
        break;
      case ProviderType.anthropic:
        _baseUrlController.text = 'https://api.anthropic.com/v1';
        break;
      case ProviderType.google:
        _baseUrlController.text = 'https://generativelanguage.googleapis.com/v1beta';
        break;
      case ProviderType.custom:
        break;
    }
  }

  String _getProviderDefaultName(ProviderType type) {
    switch (type) {
      case ProviderType.openai:
        return 'OpenAI';
      case ProviderType.anthropic:
        return 'Anthropic';
      case ProviderType.google:
        return 'Google AI';
      case ProviderType.custom:
        return '自定义提供商';
    }
  }

  Future<void> _save() async {
    if (_nameController.text.isEmpty || _apiKeyController.text.isEmpty) {
      return;
    }

    final provider = ProviderSetting(
      id: const Uuid().v4(),
      name: _nameController.text,
      type: _selectedType,
      baseUrl: _baseUrlController.text,
      apiKey: _apiKeyController.text,
      models: [],
      isEnabled: _isEnabled,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await widget.onSave(provider);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      title: const Text('添加提供商'),
      content: SizedBox(
        width: 450,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '供应商类型',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              SegmentedButton<ProviderType>(
                segments: const [
                  ButtonSegment(value: ProviderType.openai, label: Text('OpenAI')),
                  ButtonSegment(value: ProviderType.anthropic, label: Text('Anthropic')),
                  ButtonSegment(value: ProviderType.google, label: Text('Google')),
                  ButtonSegment(value: ProviderType.custom, label: Text('自定义')),
                ],
                selected: {_selectedType},
                onSelectionChanged: (types) {
                  setState(() {
                    _selectedType = types.first;
                    _updateBaseUrlForType(_selectedType);
                    if (_nameController.text.isEmpty ||
                        _nameController.text == 'OpenAI' ||
                        _nameController.text == 'Anthropic' ||
                        _nameController.text == 'Google AI' ||
                        _nameController.text == '自定义提供商') {
                      _nameController.text = _getProviderDefaultName(_selectedType);
                    }
                  });
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '启用此供应商',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  Switch(
                    value: _isEnabled,
                    onChanged: (value) => setState(() => _isEnabled = value),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: '显示名称',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _apiKeyController,
                obscureText: _obscureApiKey,
                decoration: InputDecoration(
                  labelText: 'API Key',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureApiKey ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () => setState(() => _obscureApiKey = !_obscureApiKey),
                  ),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _baseUrlController,
                decoration: InputDecoration(
                  labelText: 'API Base URL',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () => _updateBaseUrlForType(_selectedType),
                    icon: const Icon(Icons.refresh),
                    tooltip: '重置为默认',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: _save,
          child: const Text('添加'),
        ),
      ],
    );
  }
}
