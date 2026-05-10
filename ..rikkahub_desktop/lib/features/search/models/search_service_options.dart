import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_service_options.freezed.dart';
part 'search_service_options.g.dart';

@freezed
class SearchServiceOptions with _$SearchServiceOptions {
  const factory SearchServiceOptions({
    String? apiKey,
    String? apiUrl,
    int? maxResults,
    int? depth,
    String? model,
    Map<String, dynamic>? extraParams,
  }) = _SearchServiceOptions;

  factory SearchServiceOptions.fromJson(Map<String, dynamic> json) =>
      _$SearchServiceOptionsFromJson(json);
}
