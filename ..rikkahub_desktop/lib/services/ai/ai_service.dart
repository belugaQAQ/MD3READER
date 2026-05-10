abstract class AIService {
  Future<String> sendMessage({
    required String message,
    required List<Map<String, String>> history,
    required String systemPrompt,
    double? temperature,
    int? maxTokens,
  });

  Stream<String> streamMessage({
    required String message,
    required List<Map<String, String>> history,
    required String systemPrompt,
    double? temperature,
    int? maxTokens,
  });
}
