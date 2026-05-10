import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/lorebook_model.dart';
import '../providers/lorebook_provider.dart';
import '../widgets/lorebook_entry_card.dart';
import '../widgets/lorebook_entry_editor.dart';
import '../widgets/lorebook_tester.dart';

class LorebookEditPage extends ConsumerStatefulWidget {
  final String lorebookId;

  const LorebookEditPage({super.key, required this.lorebookId});

  @override
  ConsumerState<LorebookEditPage> createState() => _LorebookEditPageState();
}

class _LorebookEditPageState extends ConsumerState<LorebookEditPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  List<LorebookEntry> _entries = [];
  bool _isNew = false;
  int? _dragStartIndex;

  @override
  void initState() {
    super.initState();
    _isNew = widget.lorebookId == 'new' || widget.lorebookId.isEmpty;
    if (!_isNew) {
      _loadExistingLorebook();
    }
  }

  void _loadExistingLorebook() {
    final existing = ref.read(lorebookListProvider.notifier).getLorebookById(widget.lorebookId);
    if (existing != null) {
      _nameController.text = existing.name;
      _descriptionController.text = existing.description ?? '';
      _entries = List.from(existing.entries);
    } else {
      setState(() => _isNew = true);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Name is required'), behavior: SnackBarBehavior.floating),
      );
      return;
    }

    final id = _isNew ? DateTime.now().millisecondsSinceEpoch.toString() : widget.lorebookId;
    final lorebook = Lorebook(
      id: id,
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim().isEmpty ? null : _descriptionController.text.trim(),
      entries: _entries,
      createdAt: _isNew ? DateTime.now() : null,
      updatedAt: DateTime.now(),
    );

    try {
      if (_isNew) {
        await ref.read(lorebookListProvider.notifier).createLorebook(lorebook);
      } else {
        await ref.read(lorebookListProvider.notifier).updateLorebook(lorebook);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isNew ? 'Lorebook created' : 'Lorebook updated'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Save failed: $e'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  void _addEntry() async {
    final result = await showDialog<LorebookEntry>(
      context: context,
      builder: (context) => Dialog(
        child: SizedBox(
          width: 560,
          height: MediaQuery.of(context).size.height * 0.85,
          child: LorebookEntryEditor(
            onSave: (entry) => Navigator.of(context).pop(entry),
          ),
        ),
      ),
    );

    if (result != null) {
      setState(() => _entries = [..._entries, result]);
    }
  }

  void _editEntry(int index) async {
    final entry = _entries[index];
    final result = await showDialog<LorebookEntry>(
      context: context,
      builder: (context) => Dialog(
        child: SizedBox(
          width: 560,
          height: MediaQuery.of(context).size.height * 0.85,
          child: LorebookEntryEditor(
            initialEntry: entry,
            onSave: (updated) => Navigator.of(context).pop(updated),
          ),
        ),
      ),
    );

    if (result != null) {
      setState(() {
        _entries = [..._entries];
        _entries[index] = result;
      });
    }
  }

  void _deleteEntry(int index) {
    setState(() => _entries = [..._entries]..removeAt(index));
  }

  void _reorderEntries(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex -= 1;
    final entry = _entries.removeAt(oldIndex);
    _entries.insert(newIndex, entry);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildAppBar(theme),
            Expanded(child: _buildBody(theme)),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(color: theme.colorScheme.outlineVariant.withOpacity(0.3), width: 1),
        ),
      ),
      child: Row(
        children: [
          IconButton.outlined(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back, size: 20),
            tooltip: 'Back',
          ),
          const SizedBox(width: 8),
          Icon(_isNew ? Icons.add_circle_outline : Icons.edit_outlined, size: 22),
          const SizedBox(width: 8),
          Text(
            _isNew ? 'New Lorebook' : 'Edit Lorebook',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const Spacer(),
          Text(
            '${_entries.length} entries',
            style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(width: 16),
          FilledButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.save, size: 18),
            label: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(ThemeData theme) {
    return Row(
      children: [
        SizedBox(
          width: 320,
          child: _buildInfoPanel(theme),
        ),
        const VerticalDivider(width: 1),
        Expanded(child: _buildEntriesPanel(theme)),
      ],
    );
  }

  Widget _buildInfoPanel(ThemeData theme) {
    final colorScheme = theme.colorScheme;

    return Container(
      color: colorScheme.surfaceContainerLow,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('World Book Info', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          TextFormField(
            controller: _nameController,
            autofocus: _isNew,
            decoration: const InputDecoration(
              labelText: 'Name *',
              hintText: 'e.g., Fantasy World, Sci-Fi Universe',
              prefixIcon: Icon(Icons.auto_stories_outlined),
            ),
            textCapitalization: TextCapitalization.words,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _descriptionController,
            decoration: const InputDecoration(
              labelText: 'Description',
              hintText: 'What does this world book contain?',
              prefixIcon: Icon(Icons.description_outlined),
            ),
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
          ),
          const SizedBox(height: 24),
          _buildStatsPanel(theme, colorScheme),
          const SizedBox(height: 24),
          if (_entries.isNotEmpty)
            SizedBox(
              width: double.infinity,
              child: LorebookTester(entries: _entries),
            ),
          const Spacer(),
          _buildQuickActions(theme, colorScheme),
        ],
      ),
    );
  }

  Widget _buildStatsPanel(ThemeData theme, ColorScheme colorScheme) {
    int alwaysActiveCount = _entries.where((e) => e.alwaysActive).length;
    int keywordBasedCount = _entries.where((e) => !e.useRegex && !e.alwaysActive && e.keywords.isNotEmpty).length;
    int regexBasedCount = _entries.where((e) => e.useRegex && !e.alwaysActive).length;
    int noTriggerCount = _entries.where((e) => !e.alwaysActive && e.keywords.isEmpty && e.regexPattern == null).length;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Statistics', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          _StatRow(label: 'Total Entries', value: '${_entries.length}', colorScheme: colorScheme),
          _StatRow(label: 'Always Active', value: '$alwaysActiveCount', colorScheme: colorScheme, color: Colors.amber[700]),
          _StatRow(label: 'Keyword-based', value: '$keywordBasedCount', colorScheme: colorScheme, color: colorScheme.primary),
          _StatRow(label: 'Regex-based', value: '$regexBasedCount', colorScheme: colorScheme, color: colorScheme.secondary),
          if (noTriggerCount > 0)
            _StatRow(label: 'No Trigger', value: '$noTriggerCount', colorScheme: colorScheme, color: Colors.red[400]),
        ],
      ),
    );
  }

  Widget _buildQuickActions(ThemeData theme, ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          onPressed: () => _addSampleEntries(),
          icon: const Icon(Icons.science, size: 18),
          label: const Text('Add Sample Entries'),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () {
            if (_entries.isNotEmpty) {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Clear All Entries'),
                  content: const Text('This will remove all entries from the lorebook.'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
                    FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: () { setState(() => _entries = []); Navigator.pop(ctx); },
                      child: const Text('Clear'),
                    ),
                  ],
                ),
              );
            }
          },
          icon: const Icon(Icons.delete_sweep, size: 18, color: Colors.red),
          label: const Text('Clear All Entries', style: TextStyle(color: Colors.red)),
        ),
      ],
    );
  }

  void _addSampleEntries() {
    final now = DateTime.now();
    final samples = [
      LorebookEntry(
        id: 'sample_${now.millisecondsSinceEpoch}_1',
        content: 'The Kingdom of Aethelgard is a medieval fantasy realm known for its towering spires and ancient magic academies.',
        keywords: ['Aethelgard', 'kingdom', 'realm'],
        position: InjectionPosition.topOfChat,
        priority: 10,
        alwaysActive: false,
        comment: 'Kingdom Overview',
        createdAt: now,
      ),
      LorebookEntry(
        id: 'sample_${now.millisecondsSinceEpoch}_2',
        content: 'Dragons in this world are intelligent creatures that bond with chosen riders through a magical ritual called the Awakening.',
        keywords: ['dragon', 'rider', 'awakening'],
        position: InjectionPosition.topOfChat,
        priority: 8,
        alwaysActive: false,
        comment: 'Dragon Lore',
        createdAt: now,
      ),
      LorebookEntry(
        id: 'sample_${now.millisecondsSinceEpoch}_3',
        content: 'Magic in Aethelgard flows from Ley Lines that crisscross the land. Mages must study at the Arcanum for at least seven years.',
        keywords: ['magic', 'mage', 'arcanum', 'ley line'],
        position: InjectionPosition.topOfChat,
        priority: 6,
        caseSensitive: false,
        comment: 'Magic System',
        createdAt: now,
      ),
    ];
    setState(() => _entries = [..._entries, ...samples]);
  }

  Widget _buildEntriesPanel(ThemeData theme) {
    final colorScheme = theme.colorScheme;

    return Container(
      color: colorScheme.surface,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              border: Border(
                bottom: BorderSide(color: colorScheme.outlineVariant.withOpacity(0.2)),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.list, size: 18, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  'Entries',
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                Text(
                  'Drag to reorder',
                  style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
                const SizedBox(width: 12),
                FilledButton.tonalIcon(
                  onPressed: _addEntry,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add Entry'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _entries.isEmpty
                ? _buildEmptyEntriesState(theme, colorScheme)
                : _buildEntriesList(theme, colorScheme),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyEntriesState(ThemeData theme, ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.note_add_outlined, size: 64, color: colorScheme.onSurfaceVariant.withOpacity(0.4)),
          const SizedBox(height: 16),
          Text(
            'No entries yet',
            style: theme.textTheme.titleMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 8),
          Text(
            'Add entries to define when and what content gets injected into conversations',
            style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          FilledButton.tonalIcon(
            onPressed: _addEntry,
            icon: const Icon(Icons.add),
            label: const Text('Create First Entry'),
          ),
        ],
      ),
    );
  }

  Widget _buildEntriesList(ThemeData theme, ColorScheme colorScheme) {
    return ReorderableListView.builder(
      scrollDirection: Axis.vertical,
      itemCount: _entries.length,
      onReorder: _reorderEntries,
      buildDefaultDragHandles: false,
      proxyDecorator: (child, index, animation) {
        return AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            final t = Curves.easeInOut.transform(animation.value);
            return Transform.scale(
              scale: 1.02 + (t * 0.03),
              child: Opacity(opacity: 0.9 + (t * 0.1), child: child),
            );
          },
          child: Material(
            elevation: 6,
            borderRadius: BorderRadius.circular(10),
            color: colorScheme.surfaceContainerHighest,
            child: child,
          ),
        );
      },
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      itemBuilder: (context, index) {
        final entry = _entries[index];
        return Padding(
          key: ValueKey(entry.id),
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ReorderableDragStartListener(
                key: ValueKey('drag_${entry.id}'),
                index: index,
                child: Container(
                  width: 28,
                  height: 28,
                  margin: const EdgeInsets.only(right: 8, top: 12),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.3)),
                  ),
                  child: Center(
                    child: Icon(Icons.drag_handle, size: 18, color: colorScheme.onSurfaceVariant),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => _editEntry(index),
                  child: LorebookEntryCard(
                    entry: entry,
                    index: index,
                    onTap: () => _editEntry(index),
                    onDelete: () => _deleteEntry(index),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;
  final ColorScheme colorScheme;
  final Color? color;

  const _StatRow({
    required this.label,
    required this.value,
    required this.colorScheme,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13, color: colorScheme.onSurfaceVariant)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: (color ?? colorScheme.primary).withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: color ?? colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
