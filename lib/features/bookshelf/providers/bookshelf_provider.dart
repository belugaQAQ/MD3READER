import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/datasources/local/database/app_database.dart';
import '../../../data/repositories/book_repository.dart';

final bookshelfProvider = StreamProvider<List<Book>>((ref) {
  final repo = ref.watch(bookRepositoryProvider);
  return repo.watchAllBooks();
});
