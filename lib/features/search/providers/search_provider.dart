import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/datasources/local/database/app_database.dart';
import '../../../data/repositories/book_repository.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider = FutureProvider<List<Book>>((ref) {
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) return [];
  final repo = ref.watch(bookRepositoryProvider);
  return repo.searchBooks(query);
});
