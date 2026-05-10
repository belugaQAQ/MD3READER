class Validators {
  Validators._();

  static bool isValidUrl(String? value) {
    if (value == null || value.isEmpty) return false;
    try {
      final uri = Uri.parse(value);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (_) {
      return false;
    }
  }

  static bool isValidApiKey(String? value) {
    if (value == null || value.isEmpty) return false;
    return value.trim().length >= 10;
  }

  static bool isNotEmpty(String? value) {
    return value != null && value.trim().isNotEmpty;
  }
}
