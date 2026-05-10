import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import '../../../data/datasources/local/database/app_database.dart';
import '../../../data/repositories/book_repository.dart';
import '../../../services/import/book_import_service.dart';
import '../../../features/reader/engine/book_parser_factory.dart';

class LibraryState {
  final String currentPath;
  final List<FileSystemEntity> entities;
  final bool isLoading;

  const LibraryState({
    this.currentPath = '',
    this.entities = const [],
    this.isLoading = false,
  });

  LibraryState copyWith({
    String? currentPath,
    List<FileSystemEntity>? entities,
    bool? isLoading,
  }) {
    return LibraryState(
      currentPath: currentPath ?? this.currentPath,
      entities: entities ?? this.entities,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

final libraryProvider =
    StateNotifierProvider<LibraryNotifier, LibraryState>((ref) {
  final repo = ref.watch(bookRepositoryProvider);
  return LibraryNotifier(BookImportService(repo));
});

class LibraryNotifier extends StateNotifier<LibraryState> {
  final BookImportService _importService;

  LibraryNotifier(this._importService) : super(const LibraryState());

  Future<void> browseDirectory(String path) async {
    state = state.copyWith(isLoading: true);
    try {
      final dir = Directory(path);
      if (!await dir.exists()) {
        state = state.copyWith(isLoading: false);
        return;
      }

      final entities = await dir.list().toList();
      entities.sort((a, b) {
        final aIsDir = a is Directory;
        final bIsDir = b is Directory;
        if (aIsDir && !bIsDir) return -1;
        if (!aIsDir && bIsDir) return 1;
        return p
            .basename(a.path)
            .toLowerCase()
            .compareTo(p.basename(b.path).toLowerCase());
      });

      state = state.copyWith(
        currentPath: path,
        entities: entities,
        isLoading: false,
      );
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<Book> importBook(String filePath) async {
    return await _importService.importBook(filePath);
  }

  Future<List<Book>> importDirectory(String dirPath) async {
    return await _importService.importDirectory(dirPath);
  }

  bool isSupportedFile(String filePath) {
    return BookParserFactory.isSupported(filePath);
  }

  void goUp() {
    if (state.currentPath.isEmpty) return;
    final parent = p.dirname(state.currentPath);
    if (parent != state.currentPath) {
      browseDirectory(parent);
    }
  }
}
