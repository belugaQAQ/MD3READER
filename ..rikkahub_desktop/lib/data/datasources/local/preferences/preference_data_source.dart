import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final preferenceDataSourceProvider = Provider<PreferenceDataSource>((ref) {
  return PreferenceDataSource();
});

class PreferenceDataSource {
  SharedPreferences? _prefs;

  PreferenceDataSource();

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  SharedPreferences? get prefs => _prefs;

  static const String keyThemeMode = 'theme_mode';

  Future<ThemeMode?> getThemeMode() async {
    await init();
    final value = _prefs?.getString(keyThemeMode);
    if (value == null) return null;
    return ThemeMode.values.firstWhere((e) => e.name == value, orElse: () => ThemeMode.system);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await init();
    await _prefs?.setString(keyThemeMode, mode.name);
  }

  static const String keyLocale = 'locale';

  Future<String?> getLocale() async {
    await init();
    return _prefs?.getString(keyLocale);
  }

  Future<void> setLocale(String locale) async {
    await init();
    await _prefs?.setString(keyLocale, locale);
  }

  static const String keyDefaultModel = 'default_model_id';

  Future<String?> getDefaultModelId() async {
    await init();
    return _prefs?.getString(keyDefaultModel);
  }

  Future<void> setDefaultModelId(String modelId) async {
    await init();
    await _prefs?.setString(keyDefaultModel, modelId);
  }

  static const String keyStreamOutput = 'stream_output';

  Future<bool> isStreamOutputEnabled() async {
    await init();
    return _prefs?.getBool(keyStreamOutput) ?? true;
  }

  Future<void> setStreamOutputEnabled(bool enabled) async {
    await init();
    await _prefs?.setBool(keyStreamOutput, enabled);
  }

  static const String keyFontSize = 'font_size';

  Future<double?> getFontSize() async {
    await init();
    return _prefs?.getDouble(keyFontSize);
  }

  Future<void> setFontSize(double size) async {
    await init();
    await _prefs?.setDouble(keyFontSize, size);
  }

  static const String keyWindowWidth = 'window_width';
  static const String keyWindowHeight = 'window_height';

  Future<double?> getWindowWidth() async {
    await init();
    return _prefs?.getDouble(keyWindowWidth);
  }

  Future<void> setWindowWidth(double width) async {
    await init();
    await _prefs?.setDouble(keyWindowWidth, width);
  }

  Future<double?> getWindowHeight() async {
    await init();
    return _prefs?.getDouble(keyWindowHeight);
  }

  Future<void> setWindowHeight(double height) async {
    await init();
    await _prefs?.setDouble(keyWindowHeight, height);
  }

  Future<void> clearAll() async {
    await init();
    await _prefs?.clear();
  }
}
