import 'package:freezed_annotation/freezed_annotation.dart';

part 'mcp_models.freezed.dart';
part 'mcp_models.g.dart';

@freezed
class McpServerConfig with _$McpServerConfig {
  const factory McpServerConfig({
    required String id,
    required String name,
    required String command,
    @Default([]) List<String> args,
    @Default({}) Map<String, String> env,
    @Default(false) bool autoStart,
  }) = _McpServerConfig;

  factory McpServerConfig.fromJson(Map<String, dynamic> json) =>
      _$McpServerConfigFromJson(json);
}

@freezed
class McpTool with _$McpTool {
  const factory McpTool({
    required String name,
    required String description,
    @Default({}) Map<String, dynamic> inputSchema,
  }) = _McpTool;

  factory McpTool.fromJson(Map<String, dynamic> json) =>
      _$McpToolFromJson(json);
}

enum McpConnectionState { disconnected, connecting, connected, error }

@freezed
class McpResult with _$McpResult {
  const factory McpResult({
    @Default(true) bool isSuccess,
    String? content,
    List<McpTextContent>? textContents,
    List<McpImageContent>? imageContents,
    bool? isErrorResponse,
    String? error,
    Map<String, dynamic>? metadata,
  }) = _McpResult;

  factory McpResult.fromJson(Map<String, dynamic> json) =>
      _$McpResultFromJson(json);
}

@freezed
class McpTextContent with _$McpTextContent {
  const factory McpTextContent({
    required String type,
    required String text,
  }) = _McpTextContent;
  
  factory McpTextContent.fromJson(Map<String, dynamic> json) =>
      _$McpTextContentFromJson(json);
}

@freezed
class McpImageContent with _$McpImageContent {
  const factory McpImageContent({
    required String type,
    required String data,
    required String mimeType,
  }) = _McpImageContent;
  
  factory McpImageContent.fromJson(Map<String, dynamic> json) =>
      _$McpImageContentFromJson(json);
}
