import 'package:flutter/material.dart';

class ReaderTheme {
  final String name;
  final Color backgroundColor;
  final Color textColor;
  final Color secondaryColor;

  const ReaderTheme({
    required this.name,
    required this.backgroundColor,
    required this.textColor,
    required this.secondaryColor,
  });

  static const light = ReaderTheme(
    name: '日间白',
    backgroundColor: Color(0xFFFFFFFF),
    textColor: Color(0xFF1C1B1F),
    secondaryColor: Color(0xFF49454F),
  );

  static const green = ReaderTheme(
    name: '护眼绿',
    backgroundColor: Color(0xFFC7EDCC),
    textColor: Color(0xFF333333),
    secondaryColor: Color(0xFF555555),
  );

  static const parchment = ReaderTheme(
    name: '羊皮纸',
    backgroundColor: Color(0xFFF5EFDB),
    textColor: Color(0xFF5B4636),
    secondaryColor: Color(0xFF7D6B5D),
  );

  static const grayDark = ReaderTheme(
    name: '夜间灰',
    backgroundColor: Color(0xFF2B2B2B),
    textColor: Color(0xFFAAAAAA),
    secondaryColor: Color(0xFF888888),
  );

  static const black = ReaderTheme(
    name: '暗夜黑',
    backgroundColor: Color(0xFF000000),
    textColor: Color(0xFF888888),
    secondaryColor: Color(0xFF666666),
  );

  static const presets = [light, green, parchment, grayDark, black];
}
