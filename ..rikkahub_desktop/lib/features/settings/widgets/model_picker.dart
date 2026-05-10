import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/provider_setting.dart';
import '../../../services/ai/provider/ai_provider.dart';
import '../../../services/ai/provider/providers/openai_provider.dart';
import 'model_tags.dart';

class ModelPicker extends StatefulWidget {
  final ProviderSetting providerSetting;
  final void Function(ModelConfig) onAddModel;
  final void Function(ModelConfig) onRemoveModel;
  final void Function(List<ModelConfig>) onAddAllModels;
  final void Function(List<ModelConfig>) onRemoveAllModels;

  const ModelPicker({
    super.key,
    required this.providerSetting,
    required this.onAddModel,
    required this.onRemoveModel,
    required this.onAddAllModels,
    required this.onRemoveAllModels,
  });

  @override
  State<ModelPicker> createState() => _ModelPickerState();
}

class _ModelPickerState extends State<ModelPicker> {
  List<ModelInfo> _availableModels = [];
  bool _isLoading = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _fetchModels();
  }

  Future<void> _fetchModels() async {
    setState(() => _isLoading = true);

    try {
      final provider = OpenAIProvider();
      _availableModels = await provider.listModels(widget.providerSetting);
      _availableModels.sort((a, b) => a.id.compareTo(b.id));
    } catch (e) {
      debugPrint('Failed to fetch models: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  List<ModelInfo> get _filteredModels {
    if (_searchQuery.isEmpty) return _availableModels;
    final keywords = _searchQuery.toLowerCase().split(' ').where((k) => k.isNotEmpty).toList();
    return _availableModels.where((model) {
      return keywords.every((keyword) =>
          model.id.toLowerCase().contains(keyword) ||
          model.name.toLowerCase().contains(keyword));
    }).toList();
  }

  bool _isModelSelected(String modelId) {
    return widget.providerSetting.models.any((m) => m.modelId == modelId);
  }

  ModelConfig _createModelConfig(ModelInfo info) {
    return ModelConfig(
      id: const Uuid().v4(),
      modelId: info.id,
      displayName: info.name,
      contextLength: info.contextLength,
      abilities: [
        if (info.supportsToolUse) ModelAbility.tool,
        if (info.supportsThinking) ModelAbility.reasoning,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final filteredModels = _filteredModels;
    final unselectedCount = filteredModels
        .where((m) => !_isModelSelected(m.id))
        .length;

    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '可用模型',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  if (_isLoading)
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  else
                    TextButton(
                      onPressed: () {
                        if (unselectedCount > 0) {
                          final newModels = filteredModels
                              .where((m) => !_isModelSelected(m.id))
                              .map(_createModelConfig)
                              .toList();
                          widget.onAddAllModels(newModels);
                        } else {
                          final toRemove = widget.providerSetting.models
                              .where((m) => filteredModels.any((fm) => fm.id == m.modelId))
                              .toList();
                          widget.onRemoveAllModels(toRemove);
                        }
                      },
                      child: Text(
                        unselectedCount > 0 ? '全选 ($unselectedCount)' : '取消全选',
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  hintText: '搜索模型...',
                  prefixIcon: const Icon(Icons.search),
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
            const SizedBox(height: 8),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : filteredModels.isEmpty
                      ? Center(
                          child: Text(
                            _searchQuery.isEmpty ? '暂无可用模型' : '未找到匹配的模型',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: colorScheme.outline,
                                ),
                          ),
                        )
                      : ListView.builder(
                          controller: scrollController,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: filteredModels.length,
                          itemBuilder: (context, index) {
                            final model = filteredModels[index];
                            final isSelected = _isModelSelected(model.id);

                            return _ModelPickerItem(
                              model: model,
                              isSelected: isSelected,
                              onTap: () {
                                if (isSelected) {
                                  final existingModel = widget.providerSetting.models
                                      .firstWhere((m) => m.modelId == model.id);
                                  widget.onRemoveModel(existingModel);
                                } else {
                                  widget.onAddModel(_createModelConfig(model));
                                }
                              },
                            );
                          },
                        ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('完成'),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ModelPickerItem extends StatelessWidget {
  final ModelInfo model;
  final bool isSelected;
  final VoidCallback onTap;

  const _ModelPickerItem({
    required this.model,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      color: isSelected ? colorScheme.primaryContainer : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    model.id.isNotEmpty ? model.id[0].toUpperCase() : '?',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.id,
                      style: Theme.of(context).textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 4,
                      runSpacing: 4,
                      children: [
                        if (model.supportsVision)
                          _SmallTag(label: '视觉', color: colorScheme.tertiaryContainer),
                        if (model.supportsToolUse)
                          _SmallTag(label: '工具', color: colorScheme.primaryContainer),
                        if (model.supportsThinking)
                          _SmallTag(label: '推理', color: colorScheme.secondaryContainer),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(
                isSelected ? Icons.remove_circle_outline : Icons.add_circle_outline,
                color: isSelected ? colorScheme.error : colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SmallTag extends StatelessWidget {
  final String label;
  final Color color;

  const _SmallTag({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
      ),
    );
  }
}

void showModelPicker({
  required BuildContext context,
  required ProviderSetting providerSetting,
  required void Function(ModelConfig) onAddModel,
  required void Function(ModelConfig) onRemoveModel,
  required void Function(List<ModelConfig>) onAddAllModels,
  required void Function(List<ModelConfig>) onRemoveAllModels,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: (context) => ModelPicker(
      providerSetting: providerSetting,
      onAddModel: onAddModel,
      onRemoveModel: onRemoveModel,
      onAddAllModels: onAddAllModels,
      onRemoveAllModels: onRemoveAllModels,
    ),
  );
}
