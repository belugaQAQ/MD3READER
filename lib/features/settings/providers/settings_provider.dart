import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/reader_config.dart';
import '../../../data/datasources/local/preferences/app_preferences.dart';
import '../../../data/providers/preferences_provider.dart';

final readerConfigProvider =
    StateNotifierProvider<ReaderConfigNotifier, ReaderConfig>((ref) {
  final notifier = ReaderConfigNotifier();
  ref.listen(appPreferencesProvider, (_, next) {
    next.whenData((prefs) => notifier.setPreferences(prefs));
  });
  return notifier;
});

class ReaderConfigNotifier extends StateNotifier<ReaderConfig> {
  AppPreferences? _prefs;

  ReaderConfigNotifier() : super(const ReaderConfig());

  void setPreferences(AppPreferences prefs) {
    _prefs = prefs;
    state = state.copyWith(
      fontSize: prefs.fontSize,
      lineHeight: prefs.lineHeight,
      pageAnimation: _parsePageAnimation(prefs.pageAnimation),
    );
  }

  PageAnimationType _parsePageAnimation(String value) {
    switch (value) {
      case 'simulation':
        return PageAnimationType.simulation;
      case 'cover':
        return PageAnimationType.cover;
      case 'slide':
        return PageAnimationType.slide;
      case 'scroll':
        return PageAnimationType.scroll;
      case 'fade':
        return PageAnimationType.fade;
      case 'none':
        return PageAnimationType.none;
      default:
        return PageAnimationType.slide;
    }
  }

  String _pageAnimationToString(PageAnimationType type) {
    switch (type) {
      case PageAnimationType.simulation:
        return 'simulation';
      case PageAnimationType.cover:
        return 'cover';
      case PageAnimationType.slide:
        return 'slide';
      case PageAnimationType.scroll:
        return 'scroll';
      case PageAnimationType.fade:
        return 'fade';
      case PageAnimationType.none:
        return 'none';
    }
  }

  Future<void> updateFontSize(double size) async {
    state = state.copyWith(fontSize: size);
    await _prefs?.setFontSize(size);
  }

  Future<void> updateLineHeight(double height) async {
    state = state.copyWith(lineHeight: height);
    await _prefs?.setLineHeight(height);
  }

  Future<void> updatePageAnimation(PageAnimationType type) async {
    state = state.copyWith(pageAnimation: type);
    await _prefs?.setPageAnimation(_pageAnimationToString(type));
  }

  Future<void> updateThemePreset(ReaderThemePreset preset) async {
    state = state.copyWith(themePreset: preset);
  }
}
