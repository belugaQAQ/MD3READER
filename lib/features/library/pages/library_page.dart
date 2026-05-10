import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import '../providers/library_provider.dart';

class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final state = ref.watch(libraryProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(state.currentPath.isEmpty ? '书库' : p.basename(state.currentPath)),
        actions: [
          IconButton(
            icon: const Icon(Icons.folder_open),
            tooltip: '选择目录',
            onPressed: () => _pickDirectory(context, ref),
          ),
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: '选择文件',
            onPressed: () => _pickFiles(context, ref),
          ),
        ],
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : state.entities.isEmpty
              ? _buildEmptyState(context, colorScheme, textTheme, ref)
              : _buildFileList(context, ref, state),
    );
  }

  Widget _buildEmptyState(
    BuildContext context,
    ColorScheme colorScheme,
    TextTheme textTheme,
    WidgetRef ref,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.folder_outlined,
            size: 80,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            '选择目录或文件导入书籍',
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.tonal(
            onPressed: () => _pickFiles(context, ref),
            child: const Text('选择文件'),
          ),
        ],
      ),
    );
  }

  Widget _buildFileList(
    BuildContext context,
    WidgetRef ref,
    LibraryState state,
  ) {
    final notifier = ref.read(libraryProvider.notifier);
    return Column(
      children: [
        if (state.currentPath.isNotEmpty)
          ListTile(
            leading: const Icon(Icons.arrow_back),
            title: const Text('..'),
            onTap: () => notifier.goUp(),
          ),
        const Divider(height: 1),
        Expanded(
          child: ListView.builder(
            itemCount: state.entities.length,
            itemBuilder: (context, index) {
              final entity = state.entities[index];
              final name = p.basename(entity.path);
              final isDir = entity is Directory;
              final isSupported = !isDir && notifier.isSupportedFile(entity.path);
              final ext = !isDir ? p.extension(entity.path).toLowerCase() : '';

              return ListTile(
                leading: Icon(
                  isDir
                      ? Icons.folder
                      : _fileIcon(ext),
                  color: isDir
                      ? Theme.of(context).colorScheme.primary
                      : null,
                ),
                title: Text(name),
                subtitle: !isDir ? Text(ext.replaceFirst('.', '').toUpperCase()) : null,
                onTap: () {
                  if (isDir) {
                    notifier.browseDirectory(entity.path);
                  } else if (isSupported) {
                    _importFile(context, ref, entity.path);
                  }
                },
              );
            },
          ),
        ),
      ],
    );
  }

  IconData _fileIcon(String ext) {
    switch (ext) {
      case '.epub':
        return Icons.menu_book;
      case '.txt':
        return Icons.description;
      case '.mobi':
      case '.azw3':
        return Icons.book;
      default:
        return Icons.insert_drive_file;
    }
  }

  Future<void> _pickDirectory(BuildContext context, WidgetRef ref) async {
    try {
      final result = await FilePicker.platform.getDirectoryPath(
        dialogTitle: '选择书籍目录',
      );
      if (result != null) {
        ref.read(libraryProvider.notifier).browseDirectory(result);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('选择目录失败: $e')),
        );
      }
    }
  }

  Future<void> _pickFiles(BuildContext context, WidgetRef ref) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        dialogTitle: '选择书籍文件',
        type: FileType.custom,
        allowedExtensions: ['epub', 'txt', 'mobi', 'azw3'],
        allowMultiple: true,
      );
      if (result != null && context.mounted) {
        for (final file in result.files) {
          if (file.path != null) {
            await _importFile(context, ref, file.path!);
          }
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('选择文件失败: $e')),
        );
      }
    }
  }

  Future<void> _importFile(
    BuildContext context,
    WidgetRef ref,
    String filePath,
  ) async {
    try {
      final book = await ref.read(libraryProvider.notifier).importBook(filePath);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('导入成功: ${book.title}')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('导入失败: $e')),
        );
      }
    }
  }
}
