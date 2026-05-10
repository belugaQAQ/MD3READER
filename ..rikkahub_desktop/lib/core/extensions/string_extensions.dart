extension StringExtensions on String? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  bool get isNotNullOrEmpty => !isNullOrEmpty;

  String get orEmpty {
    return this ?? '';
  }

  String get capitalize {
    if (isNullOrEmpty) return '';
    return this![0].toUpperCase() + this!.substring(1);
  }

  String get capitalizeFirstOfEach {
    if (isNullOrEmpty) return '';
    return this!
        .split(' ')
        .map((word) => word.isEmpty ? word : word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }

  bool get isValidEmail {
    if (isNullOrEmpty) return false;
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this!);
  }

  String truncate(int length, {String suffix = '...'}) {
    if (isNullOrEmpty || this!.length <= length) return this!;
    return this!.substring(0, length) + suffix;
  }
}
