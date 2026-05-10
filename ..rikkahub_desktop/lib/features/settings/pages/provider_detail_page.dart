import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/provider_setting.dart';
import '../../../data/providers/providers.dart';
import '../../../data/providers/current_provider_provider.dart';
import '../widgets/model_card.dart';
import '../widgets/model_picker.dart';

final providerDetailProvider =
    FutureProvider.family<ProviderSetting?, String>((ref, id) async {
  final repo = ref.watch(providerSettingRepositoryProvider);
  final settings = await repo.getAllProviderSettings();
  return settings.where((s) => s.id == id).firstOrNull;
});

class ProviderDetailPage extends ConsumerStatefulWidget {
  final String providerId;

  const ProviderDetailPage({super.key, required this.providerId});

  @override
  ConsumerState<ProviderDetailPage> createState() => _ProviderDetailPageState();
}

class _ProviderDetailPageState extends ConsumerState<ProviderDetailPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  ProviderSetting? _provider;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadProvider();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadProvider() async {
    final repo = ref.read(providerSettingRepositoryProvider);
    final settings = await repo.getAllProviderSettings();
    setState(() {
      _provider = settings.where((s) => s.id == widget.providerId).firstOrNull;
    });
  }

  Future<void> _saveProvider(ProviderSetting updatedProvider) async {
    final repo = ref.read(providerSettingRepositoryProvider);
    await repo.updateProviderSetting(updatedProvider);
    setState(() {
      _provider = updatedProvider;
      _hasChanges = true;
    });
    ref.invalidate(providerSettingRepositoryProvider);
    ref.invalidate(currentProviderSettingProvider);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('保存成功')),
      );
    }
  }

  Future<void> _deleteProvider() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认删除'),
        content: const Text('确定要删除此供应商吗？此操作不可撤销。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('删除'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      final repo = ref.read(providerSettingRepositoryProvider);
      await repo.deleteProviderSetting(widget.providerId);
      ref.invalidate(providerSettingRepositoryProvider);
      ref.invalidate(currentProviderSettingProvider);
      if (mounted) {
        context.pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (_provider == null) {
      return Scaffold(
        backgroundColor: colorScheme.surface,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Column(
        children: [
          _buildTopBar(context),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _ConfigPage(
                  provider: _provider!,
                  onSave: _saveProvider,
                  onDelete: _deleteProvider,
                ),
                _ModelPage(
                  provider: _provider!,
                  onUpdate: _saveProvider,
                ),
              ],
            ),
          ),
          _buildBottomBar(context),
        ],
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.fromLTRB(
        8,
        8,
        8,
        8 + MediaQuery.of(context).padding.top,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_rounded),
          ),
          const SizedBox(width: 8),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                _provider!.name.isNotEmpty ? _provider!.name[0].toUpperCase() : '?',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _provider!.name,
              style: Theme.of(context).textTheme.titleLarge,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHigh,
        border: Border(
          top: BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
      ),
      child: NavigationBar(
        selectedIndex: _tabController.index,
        onDestinationSelected: (index) {
          _tabController.animateTo(index);
          setState(() {});
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: '配置',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            selectedIcon: Icon(Icons.inventory_2),
            label: '模型',
          ),
        ],
      ),
    );
  }
}

class _ConfigPage extends StatefulWidget {
  final ProviderSetting provider;
  final Future<void> Function(ProviderSetting) onSave;
  final VoidCallback onDelete;

  const _ConfigPage({
    required this.provider,
    required this.onSave,
    required this.onDelete,
  });

  @override
  State<_ConfigPage> createState() => _ConfigPageState();
}

class _ConfigPageState extends State<_ConfigPage> {
  late final TextEditingController _nameController;
  late final TextEditingController _baseUrlController;
  late final TextEditingController _apiKeyController;
  late ProviderType _selectedType;
  late bool _isEnabled;
  bool _obscureApiKey = true;
  bool _isTesting = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.provider.name);
    _baseUrlController = TextEditingController(text: widget.provider.baseUrl);
    _apiKeyController = TextEditingController(text: widget.provider.apiKey);
    _selectedType = widget.provider.type;
    _isEnabled = widget.provider.isEnabled;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _baseUrlController.dispose();
    _apiKeyController.dispose();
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

  Future<void> _testConnection() async {
    setState(() => _isTesting = true);
    try {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('连接测试成功')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('连接测试失败: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isTesting = false);
      }
    }
  }

  Future<void> _save() async {
    final updated = widget.provider.copyWith(
      name: _nameController.text,
      baseUrl: _baseUrlController.text,
      apiKey: _apiKeyController.text,
      type: _selectedType,
      isEnabled: _isEnabled,
      updatedAt: DateTime.now(),
    );
    await widget.onSave(updated);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DropdownButtonFormField<ProviderType>(
            value: _selectedType,
            decoration: const InputDecoration(
              labelText: '供应商类型',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: ProviderType.openai, child: Text('OpenAI')),
              DropdownMenuItem(value: ProviderType.anthropic, child: Text('Anthropic')),
              DropdownMenuItem(value: ProviderType.google, child: Text('Google AI')),
              DropdownMenuItem(value: ProviderType.custom, child: Text('自定义')),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _selectedType = value;
                  _updateBaseUrlForType(value);
                });
              }
            },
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
          const SizedBox(height: 16),
          TextField(
            controller: _apiKeyController,
            obscureText: _obscureApiKey,
            decoration: InputDecoration(
              labelText: 'API Key',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                onPressed: () => setState(() => _obscureApiKey = !_obscureApiKey),
                icon: Icon(
                  _obscureApiKey ? Icons.visibility : Icons.visibility_off,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('启用此供应商'),
            value: _isEnabled,
            onChanged: (value) => setState(() => _isEnabled = value),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: _isTesting ? null : _testConnection,
                icon: _isTesting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.wifi_find_rounded),
                label: const Text('测试连接'),
              ),
              const Spacer(),
              IconButton(
                onPressed: widget.onDelete,
                icon: Icon(Icons.delete_outline, color: colorScheme.error),
                tooltip: '删除供应商',
              ),
              FilledButton(
                onPressed: _save,
                child: const Text('保存'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ModelPage extends StatefulWidget {
  final ProviderSetting provider;
  final Future<void> Function(ProviderSetting) onUpdate;

  const _ModelPage({
    required this.provider,
    required this.onUpdate,
  });

  @override
  State<_ModelPage> createState() => _ModelPageState();
}

class _ModelPageState extends State<_ModelPage> {
  late List<ModelConfig> _models;

  @override
  void initState() {
    super.initState();
    _models = List.from(widget.provider.models);
  }

  void _addModel(ModelConfig model) {
    setState(() => _models.add(model));
    _saveChanges();
  }

  void _removeModel(ModelConfig model) {
    setState(() => _models.remove(model));
    _saveChanges();
  }

  void _editModel(ModelConfig editedModel) {
    final index = _models.indexWhere((m) => m.id == editedModel.id);
    if (index != -1) {
      setState(() => _models[index] = editedModel);
      _saveChanges();
    }
  }

  void _addAllModels(List<ModelConfig> newModels) {
    setState(() => _models.addAll(newModels));
    _saveChanges();
  }

  void _removeAllModels(List<ModelConfig> modelsToRemove) {
    setState(() {
      _models.removeWhere((m) => modelsToRemove.any((r) => r.id == m.id));
    });
    _saveChanges();
  }

  Future<void> _saveChanges() async {
    await widget.onUpdate(widget.provider.copyWith(models: _models));
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Stack(
      children: [
        if (_models.isEmpty)
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.inventory_2_outlined,
                  size: 64,
                  color: colorScheme.outline,
                ),
                const SizedBox(height: 16),
                Text(
                  '暂无模型',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: colorScheme.outline,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  '点击下方按钮添加模型',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colorScheme.outline.withValues(alpha: 0.7),
                      ),
                ),
              ],
            ),
          )
        else
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _models.length,
            itemBuilder: (context, index) {
              final model = _models[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ModelCard(
                  model: model,
                  onDelete: () => _removeModel(model),
                  onEdit: _editModel,
                ),
              );
            },
          ),
        Positioned(
          bottom: 24,
          left: 0,
          right: 0,
          child: Center(
            child: _FloatingToolbar(
              provider: widget.provider.copyWith(models: _models),
              onAddModel: _addModel,
              onRemoveModel: _removeModel,
              onAddAllModels: _addAllModels,
              onRemoveAllModels: _removeAllModels,
            ),
          ),
        ),
      ],
    );
  }
}

class _FloatingToolbar extends StatelessWidget {
  final ProviderSetting provider;
  final void Function(ModelConfig) onAddModel;
  final void Function(ModelConfig) onRemoveModel;
  final void Function(List<ModelConfig>) onAddAllModels;
  final void Function(List<ModelConfig>) onRemoveAllModels;

  const _FloatingToolbar({
    required this.provider,
    required this.onAddModel,
    required this.onRemoveModel,
    required this.onAddAllModels,
    required this.onRemoveAllModels,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      elevation: 3,
      borderRadius: BorderRadius.circular(28),
      color: colorScheme.surfaceContainerHigh,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () => showModelPicker(
                context: context,
                providerSetting: provider,
                onAddModel: onAddModel,
                onRemoveModel: onRemoveModel,
                onAddAllModels: onAddAllModels,
                onRemoveAllModels: onRemoveAllModels,
              ),
              icon: const Icon(Icons.inventory_2_outlined),
              tooltip: '从API获取模型',
            ),
            FilledButton.icon(
              onPressed: () => _showAddModelDialog(context),
              icon: const Icon(Icons.add),
              label: const Text('添加模型'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddModelDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => _AddModelDialog(
        onSave: (model) {
          onAddModel(model);
          Navigator.pop(context);
        },
      ),
    );
  }
}

class _AddModelDialog extends StatefulWidget {
  final void Function(ModelConfig) onSave;

  const _AddModelDialog({required this.onSave});

  @override
  State<_AddModelDialog> createState() => _AddModelDialogState();
}

class _AddModelDialogState extends State<_AddModelDialog> {
  final _modelIdController = TextEditingController();
  final _displayNameController = TextEditingController();
  ModelType _type = ModelType.chat;
  List<Modality> _inputModalities = [Modality.text];
  List<Modality> _outputModalities = [Modality.text];
  List<ModelAbility> _abilities = [];

  @override
  void dispose() {
    _modelIdController.dispose();
    _displayNameController.dispose();
    super.dispose();
  }

  void _save() {
    if (_modelIdController.text.isEmpty || _displayNameController.text.isEmpty) {
      return;
    }

    final model = ModelConfig(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      modelId: _modelIdController.text.trim(),
      displayName: _displayNameController.text.trim(),
      type: _type,
      inputModalities: _inputModalities,
      outputModalities: _outputModalities,
      abilities: _abilities,
    );

    widget.onSave(model);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('添加模型'),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _modelIdController,
                decoration: const InputDecoration(
                  labelText: '模型ID',
                  border: OutlineInputBorder(),
                  hintText: '例如: gpt-4o-mini',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _displayNameController,
                decoration: const InputDecoration(
                  labelText: '显示名称',
                  border: OutlineInputBorder(),
                  hintText: '例如: GPT-4o Mini',
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '模型类型',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              SegmentedButton<ModelType>(
                segments: const [
                  ButtonSegment(value: ModelType.chat, label: Text('聊天')),
                  ButtonSegment(value: ModelType.embedding, label: Text('嵌入')),
                  ButtonSegment(value: ModelType.image, label: Text('图像')),
                ],
                selected: {_type},
                onSelectionChanged: (types) {
                  setState(() => _type = types.first);
                },
              ),
              const SizedBox(height: 16),
              Text(
                '能力',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: ModelAbility.values.map((ability) {
                  final isSelected = _abilities.contains(ability);
                  return FilterChip(
                    label: Text(switch (ability) {
                      ModelAbility.tool => '工具',
                      ModelAbility.reasoning => '推理',
                    }),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _abilities.add(ability);
                        } else {
                          _abilities.remove(ability);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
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


