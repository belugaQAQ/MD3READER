import 'package:freezed_annotation/freezed_annotation.dart';

part 'reader_config.freezed.dart';
part 'reader_config.g.dart';

enum PageAnimationType { simulation, cover, slide, scroll, fade, none }
enum ReaderThemePreset { light, green, parchment, grayDark, black, custom }

@freezed
class ReaderConfig with _$ReaderConfig {
  const factory ReaderConfig({
    @Default(16.0) double fontSize,
    @Default('') String fontFamily,
    @Default(1.8) double lineHeight,
    @Default(0.0) double paragraphSpacing,
    @Default(true) bool bold,
    @Default(PageAnimationType.slide) PageAnimationType pageAnimation,
    @Default(ReaderThemePreset.light) ReaderThemePreset themePreset,
    @Default(0xFF1C1B1F) int textColor,
    @Default(0xFFFFFFFF) int backgroundColor,
  }) = _ReaderConfig;

  factory ReaderConfig.fromJson(Map<String, dynamic> json) =>
      _$ReaderConfigFromJson(json);
}
