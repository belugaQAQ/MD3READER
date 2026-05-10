import 'package:flutter/material.dart';
import '../../../core/theme/responsive_layout.dart';
import '../../../data/datasources/local/database/app_database.dart';
import 'book_cover_card.dart';

class BookGridView extends StatelessWidget {
  final List<Book> books;
  final ValueChanged<Book> onBookTap;

  const BookGridView({
    super.key,
    required this.books,
    required this.onBookTap,
  });

  @override
  Widget build(BuildContext context) {
    final columns = ResponsiveLayout.bookGridColumns(context);
    const spacing = 12.0;

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
        childAspectRatio: 0.6,
      ),
      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];
        return BookCoverCard(
          book: book,
          onTap: () => onBookTap(book),
        );
      },
    );
  }
}
