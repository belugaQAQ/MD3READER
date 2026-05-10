import 'package:flutter/material.dart';
class ReaderPage extends StatelessWidget {
  final int bookId;
  const ReaderPage({super.key, required this.bookId});
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Text('阅读器 - 书籍 $bookId')));
}
