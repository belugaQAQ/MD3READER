// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reader_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReaderConfigImpl _$$ReaderConfigImplFromJson(
  Map<String, dynamic> json,
) => _$ReaderConfigImpl(
  fontSize: (json['fontSize'] as num?)?.toDouble() ?? 16.0,
  fontFamily: json['fontFamily'] as String? ?? '',
  lineHeight: (json['lineHeight'] as num?)?.toDouble() ?? 1.8,
  paragraphSpacing: (json['paragraphSpacing'] as num?)?.toDouble() ?? 0.0,
  bold: json['bold'] as bool? ?? true,
  pageAnimation:
      $enumDecodeNullable(_$PageAnimationTypeEnumMap, json['pageAnimation']) ??
      PageAnimationType.slide,
  themePreset:
      $enumDecodeNullable(_$ReaderThemePresetEnumMap, json['themePreset']) ??
      ReaderThemePreset.light,
  textColor: (json['textColor'] as num?)?.toInt() ?? 0xFF1C1B1F,
  backgroundColor: (json['backgroundColor'] as num?)?.toInt() ?? 0xFFFFFFFF,
);

Map<String, dynamic> _$$ReaderConfigImplToJson(_$ReaderConfigImpl instance) =>
    <String, dynamic>{
      'fontSize': instance.fontSize,
      'fontFamily': instance.fontFamily,
      'lineHeight': instance.lineHeight,
      'paragraphSpacing': instance.paragraphSpacing,
      'bold': instance.bold,
      'pageAnimation': _$PageAnimationTypeEnumMap[instance.pageAnimation]!,
      'themePreset': _$ReaderThemePresetEnumMap[instance.themePreset]!,
      'textColor': instance.textColor,
      'backgroundColor': instance.backgroundColor,
    };

const _$PageAnimationTypeEnumMap = {
  PageAnimationType.simulation: 'simulation',
  PageAnimationType.cover: 'cover',
  PageAnimationType.slide: 'slide',
  PageAnimationType.scroll: 'scroll',
  PageAnimationType.fade: 'fade',
  PageAnimationType.none: 'none',
};

const _$ReaderThemePresetEnumMap = {
  ReaderThemePreset.light: 'light',
  ReaderThemePreset.green: 'green',
  ReaderThemePreset.parchment: 'parchment',
  ReaderThemePreset.grayDark: 'grayDark',
  ReaderThemePreset.black: 'black',
  ReaderThemePreset.custom: 'custom',
};
