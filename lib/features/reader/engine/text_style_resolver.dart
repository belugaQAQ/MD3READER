import 'package:flutter/material.dart';
import '../../../data/models/reader_config.dart';

class TextStyleResolver {
  final ReaderConfig config;

  TextStyleResolver(this.config);

  TextStyle get bodyStyle => TextStyle(
        fontSize: config.fontSize,
        fontFamily: config.fontFamily.isNotEmpty ? config.fontFamily : null,
        fontWeight: config.bold ? FontWeight.w600 : FontWeight.w400,
        height: config.lineHeight,
        color: Color(config.textColor),
      );

  TextStyle get titleStyle => TextStyle(
        fontSize: config.fontSize * 1.3,
        fontWeight: FontWeight.w700,
        height: 1.5,
        color: Color(config.textColor),
      );

  TextStyle get subtitleStyle => TextStyle(
        fontSize: config.fontSize * 1.1,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: Color(config.textColor),
      );

  /// 段落间距
  double get paragraphSpacing => config.paragraphSpacing > 0
      ? config.paragraphSpacing
      : config.fontSize * config.lineHeight * 0.5;

  /// 内容区域内边距
  EdgeInsets get contentPadding => const EdgeInsets.symmetric(
        horizontal: 20.0,
        vertical: 16.0,
      );
}
