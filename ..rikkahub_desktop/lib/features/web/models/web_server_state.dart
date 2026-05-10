import 'package:freezed_annotation/freezed_annotation.dart';

part 'web_server_state.freezed.dart';

@freezed
class WebServerState with _$WebServerState {
  const factory WebServerState({
    @Default(false) bool isRunning,
    @Default(false) bool isStarting,
    int? port,
    String? address,
    @Default(false) bool hasPassword,
    @Default(true) bool localOnly,
    DateTime? startedAt,
    String? error,
  }) = _WebServerState;
}
