import 'package:freezed_annotation/freezed_annotation.dart';

part 'text_generation_params.freezed.dart';
part 'text_generation_params.g.dart';

@freezed
class TextGenerationParams with _$TextGenerationParams {
  const factory TextGenerationParams({
    String? modelId,
    double? temperature,
    double? topP,
    int? maxTokens,
    int? thinkingBudget,
    List<String>? stopSequences,
    int? contextSize,
  }) = _TextGenerationParams;

  factory TextGenerationParams.fromJson(Map<String, dynamic> json) =>
      _$TextGenerationParamsFromJson(json);

  static const TextGenerationParams defaultParams = TextGenerationParams();
}
