extension StringExtensions on String {
  String get capitalize => isEmpty ? '' : '${this[0].toUpperCase()}${substring(1)}';
  String get ellipsis => length > 50 ? '${substring(0, 50)}...' : this;
}
