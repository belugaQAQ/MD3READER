import 'package:flutter/material.dart';
import '../../../data/models/provider_setting.dart';
import 'model_tags.dart';

class ModelCard extends StatefulWidget {
  final ModelConfig model;
  final VoidCallback onDelete;
  final void Function(ModelConfig) onEdit;

  const ModelCard({
    super.key,
    required this.model,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  State<ModelCard> createState() => _ModelCardState();
}

class _ModelCardState extends State<ModelCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _isHovered
                ? colorScheme.outline.withValues(alpha: 0.5)
                : colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    widget.model.displayName.isNotEmpty
                        ? widget.model.displayName[0].toUpperCase()
                        : '?',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.model.displayName,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 4,
                      runSpacing: 4,
                      children: [
                        ModelTypeTag(type: widget.model.type),
                        ModelModalityTag(
                          inputModalities: widget.model.inputModalities,
                          outputModalities: widget.model.outputModalities,
                        ),
                        ModelAbilityTag(abilities: widget.model.abilities),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () => _showEditDialog(context),
                    icon: const Icon(Icons.edit_outlined),
                    iconSize: 20,
                    tooltip: '编辑',
                  ),
                  if (_isHovered)
                    IconButton(
                      onPressed: () => _showDeleteConfirmDialog(context),
                      icon: Icon(
                        Icons.delete_outline,
                        color: colorScheme.error,
                      ),
                      iconSize: 20,
                      tooltip: '删除',
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ModelEditDialog(
        model: widget.model,
        onSave: (editedModel) {
          widget.onEdit(editedModel);
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void _showDeleteConfirmDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认删除'),
        content: Text('确定要删除模型 "${widget.model.displayName}" 吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              widget.onDelete();
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('删除'),
          ),
        ],
      ),
    );
  }
}

class ModelEditDialog extends StatefulWidget {
  final ModelConfig model;
  final void Function(ModelConfig) onSave;

  const ModelEditDialog({
    super.key,
    required this.model,
    required this.onSave,
  });

  @override
  State<ModelEditDialog> createState() => _ModelEditDialogState();
}

class _ModelEditDialogState extends State<ModelEditDialog>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late TextEditingController _displayNameController;
  late ModelConfig _editedModel;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _displayNameController =
        TextEditingController(text: widget.model.displayName);
    _editedModel = widget.model;
  }

  @override
  void dispose() {
    _tabController.dispose();
    _displayNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Dialog(
      child: Container(
        width: 500,
        height: 600,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
                const Spacer(),
                Text(
                  '编辑模型',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                const SizedBox(width: 40),
              ],
            ),
            const SizedBox(height: 8),
            TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: '基本设置'),
                Tab(text: '高级设置'),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildBasicSettings(context),
                  _buildAdvancedSettings(context),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('取消'),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    widget.onSave(_editedModel.copyWith(
                      displayName: _displayNameController.text,
                    ));
                  },
                  child: const Text('保存'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicSettings(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _displayNameController,
            decoration: const InputDecoration(
              labelText: '显示名称',
              border: OutlineInputBorder(),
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
            selected: {_editedModel.type},
            onSelectionChanged: (types) {
              setState(() {
                _editedModel = _editedModel.copyWith(type: types.first);
              });
            },
          ),
          const SizedBox(height: 16),
          Text(
            '输入模态',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: Modality.values.map((modality) {
              final isSelected = _editedModel.inputModalities.contains(modality);
              return FilterChip(
                label: Text(switch (modality) {
                  Modality.text => '文本',
                  Modality.image => '图像',
                }),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    final modalities = List<Modality>.from(_editedModel.inputModalities);
                    if (selected) {
                      modalities.add(modality);
                    } else {
                      modalities.remove(modality);
                    }
                    _editedModel = _editedModel.copyWith(inputModalities: modalities);
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Text(
            '输出模态',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: Modality.values.map((modality) {
              final isSelected = _editedModel.outputModalities.contains(modality);
              return FilterChip(
                label: Text(switch (modality) {
                  Modality.text => '文本',
                  Modality.image => '图像',
                }),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    final modalities = List<Modality>.from(_editedModel.outputModalities);
                    if (selected) {
                      modalities.add(modality);
                    } else {
                      modalities.remove(modality);
                    }
                    _editedModel = _editedModel.copyWith(outputModalities: modalities);
                  });
                },
              );
            }).toList(),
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
              final isSelected = _editedModel.abilities.contains(ability);
              return FilterChip(
                avatar: Icon(
                  switch (ability) {
                    ModelAbility.tool => Icons.build_rounded,
                    ModelAbility.reasoning => Icons.psychology_rounded,
                  },
                  size: 16,
                ),
                label: Text(switch (ability) {
                  ModelAbility.tool => '工具',
                  ModelAbility.reasoning => '推理',
                }),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    final abilities = List<ModelAbility>.from(_editedModel.abilities);
                    if (selected) {
                      abilities.add(ability);
                    } else {
                      abilities.remove(ability);
                    }
                    _editedModel = _editedModel.copyWith(abilities: abilities);
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvancedSettings(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '上下文长度',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          TextField(
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: '上下文长度',
              border: OutlineInputBorder(),
              hintText: '例如: 4096',
            ),
            controller: TextEditingController(
              text: _editedModel.contextLength?.toString() ?? '',
            ),
            onChanged: (value) {
              final length = int.tryParse(value);
              setState(() {
                _editedModel = _editedModel.copyWith(contextLength: length);
              });
            },
          ),
          const SizedBox(height: 16),
          Text(
            '模型ID',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
          const SizedBox(height: 4),
          SelectableText(
            _editedModel.modelId,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontFamily: 'monospace',
                ),
          ),
        ],
      ),
    );
  }
}
