import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/storage_constants.dart';

class AppPreferences {
  final SharedPreferences _prefs;
  AppPreferences(this._prefs);

  ThemeMode get themeMode {
    final value = _prefs.getString(StorageConstants.themeMode);
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) =>
      _prefs.setString(StorageConstants.themeMode, mode.name);

  double get fontSize => _prefs.getDouble(StorageConstants.fontSize) ?? 16.0;
  Future<void> setFontSize(double size) =>
      _prefs.setDouble(StorageConstants.fontSize, size);

  double get lineHeight =>
      _prefs.getDouble(StorageConstants.lineHeight) ?? 1.8;
  Future<void> setLineHeight(double height) =>
      _prefs.setDouble(StorageConstants.lineHeight, height);

  String get pageAnimation =>
      _prefs.getString(StorageConstants.pageAnimation) ?? 'slide';
  Future<void> setPageAnimation(String type) =>
      _prefs.setString(StorageConstants.pageAnimation, type);

  String? get webdavUrl => _prefs.getString(StorageConstants.webdavUrl);
  Future<void> setWebdavUrl(String url) =>
      _prefs.setString(StorageConstants.webdavUrl, url);

  String? get webdavUser => _prefs.getString(StorageConstants.webdavUser);
  Future<void> setWebdavUser(String user) =>
      _prefs.setString(StorageConstants.webdavUser, user);

  String? get webdavPassword =>
      _prefs.getString(StorageConstants.webdavPassword);
  Future<void> setWebdavPassword(String password) =>
      _prefs.setString(StorageConstants.webdavPassword, password);
}
