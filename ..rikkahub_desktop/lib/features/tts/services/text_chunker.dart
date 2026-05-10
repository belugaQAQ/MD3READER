class TextChunker {
  static const int maxChunkLength = 4000;
  static const int minChunkLength = 100;
  static const int maxSentenceLength = 800;

  static final RegExp _sentenceEndRegex = RegExp(
    r'[。！？.!?\n]+',
  );
  static final RegExp _clauseSeparator = RegExp(
    r'[，,；;：:\s]+',
  );

  static List<String> chunk(String text, {int? maxLength}) {
    if (text.trim().isEmpty) return [];

    final effectiveMaxLength = maxLength ?? maxChunkLength;

    if (text.length <= effectiveMaxLength) {
      return [text];
    }

    final chunks = <String>[];
    var remaining = text;

    while (remaining.isNotEmpty) {
      final chunk = _extractNextChunk(remaining, effectiveMaxLength);
      if (chunk.isEmpty) break;
      chunks.add(chunk);
      remaining = remaining.substring(chunk.length).trimLeft();
    }

    return chunks.where((c) => c.trim().isNotEmpty).toList();
  }

  static String _extractNextChunk(String text, int maxLength) {
    if (text.length <= maxLength) return text;

    final segment = text.substring(0, maxLength);

    final lastSentenceMatch =
        _sentenceEndRegex.allMatches(segment).lastOrNull;
    if (lastSentenceMatch != null &&
        lastSentenceMatch.end > minChunkLength) {
      return text.substring(0, lastSentenceMatch.end);
    }

    final lastClauseMatch =
        _clauseSeparator.allMatches(segment).lastOrNull;
    if (lastClauseMatch != null && lastClauseMatch.end > minChunkLength) {
      return text.substring(0, lastClauseMatch.end);
    }

    final lastSpace = segment.lastIndexOf(' ');
    if (lastSpace > minChunkLength) {
      return text.substring(0, lastSpace);
    }

    return segment;
  }

  static int estimateChunksCount(String text, {int? maxLength}) {
    final effectiveMaxLength = maxLength ?? maxChunkLength;
    if (text.isEmpty) return 0;
    if (text.length <= effectiveMaxLength) return 1;

    final sentenceCount = _sentenceEndRegex.allMatches(text).length;
    if (sentenceCount > 0) {
      return (text.length / (effectiveMaxLength * 0.7)).ceil();
    }
    return (text.length / effectiveMaxLength).ceil();
  }
}
