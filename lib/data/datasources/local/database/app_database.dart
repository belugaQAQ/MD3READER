import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';
import 'tables/books_table.dart';
import 'tables/book_groups_table.dart';
import 'tables/reading_progress_table.dart';
import 'tables/bookmarks_table.dart';
import 'tables/replace_rules_table.dart';
import 'tables/read_records_table.dart';
import 'daos/books_dao.dart';
import 'daos/book_groups_dao.dart';
import 'daos/reading_progress_dao.dart';
import 'daos/bookmarks_dao.dart';
import 'daos/replace_rules_dao.dart';
import 'daos/read_records_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    BooksTable,
    BookGroupsTable,
    ReadingProgressTable,
    BookmarksTable,
    ReplaceRulesTable,
    ReadRecordsTable,
  ],
  daos: [
    BooksDao,
    BookGroupsDao,
    ReadingProgressDao,
    BookmarksDao,
    ReplaceRulesDao,
    ReadRecordsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  BooksDao get booksDao => BooksDao(this);
  @override
  BookGroupsDao get bookGroupsDao => BookGroupsDao(this);
  @override
  ReadingProgressDao get readingProgressDao => ReadingProgressDao(this);
  @override
  BookmarksDao get bookmarksDao => BookmarksDao(this);
  @override
  ReplaceRulesDao get replaceRulesDao => ReplaceRulesDao(this);
  @override
  ReadRecordsDao get readRecordsDao => ReadRecordsDao(this);
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'ebook_reader.db'));
    return NativeDatabase.createInBackground(file);
  });
}
