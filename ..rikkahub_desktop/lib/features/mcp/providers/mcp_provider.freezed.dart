// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mcp_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$McpState {
  List<McpServerConfig> get servers => throw _privateConstructorUsedError;
  Map<String, List<McpTool>> get serverTools =>
      throw _privateConstructorUsedError;
  Map<String, McpConnectionState> get connectionStates =>
      throw _privateConstructorUsedError;
  String? get activeServerId => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of McpState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $McpStateCopyWith<McpState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $McpStateCopyWith<$Res> {
  factory $McpStateCopyWith(McpState value, $Res Function(McpState) then) =
      _$McpStateCopyWithImpl<$Res, McpState>;
  @useResult
  $Res call({
    List<McpServerConfig> servers,
    Map<String, List<McpTool>> serverTools,
    Map<String, McpConnectionState> connectionStates,
    String? activeServerId,
    String? error,
  });
}

/// @nodoc
class _$McpStateCopyWithImpl<$Res, $Val extends McpState>
    implements $McpStateCopyWith<$Res> {
  _$McpStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of McpState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? servers = null,
    Object? serverTools = null,
    Object? connectionStates = null,
    Object? activeServerId = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            servers: null == servers
                ? _value.servers
                : servers // ignore: cast_nullable_to_non_nullable
                      as List<McpServerConfig>,
            serverTools: null == serverTools
                ? _value.serverTools
                : serverTools // ignore: cast_nullable_to_non_nullable
                      as Map<String, List<McpTool>>,
            connectionStates: null == connectionStates
                ? _value.connectionStates
                : connectionStates // ignore: cast_nullable_to_non_nullable
                      as Map<String, McpConnectionState>,
            activeServerId: freezed == activeServerId
                ? _value.activeServerId
                : activeServerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$McpStateImplCopyWith<$Res>
    implements $McpStateCopyWith<$Res> {
  factory _$$McpStateImplCopyWith(
    _$McpStateImpl value,
    $Res Function(_$McpStateImpl) then,
  ) = __$$McpStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<McpServerConfig> servers,
    Map<String, List<McpTool>> serverTools,
    Map<String, McpConnectionState> connectionStates,
    String? activeServerId,
    String? error,
  });
}

/// @nodoc
class __$$McpStateImplCopyWithImpl<$Res>
    extends _$McpStateCopyWithImpl<$Res, _$McpStateImpl>
    implements _$$McpStateImplCopyWith<$Res> {
  __$$McpStateImplCopyWithImpl(
    _$McpStateImpl _value,
    $Res Function(_$McpStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of McpState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? servers = null,
    Object? serverTools = null,
    Object? connectionStates = null,
    Object? activeServerId = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _$McpStateImpl(
        servers: null == servers
            ? _value._servers
            : servers // ignore: cast_nullable_to_non_nullable
                  as List<McpServerConfig>,
        serverTools: null == serverTools
            ? _value._serverTools
            : serverTools // ignore: cast_nullable_to_non_nullable
                  as Map<String, List<McpTool>>,
        connectionStates: null == connectionStates
            ? _value._connectionStates
            : connectionStates // ignore: cast_nullable_to_non_nullable
                  as Map<String, McpConnectionState>,
        activeServerId: freezed == activeServerId
            ? _value.activeServerId
            : activeServerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$McpStateImpl implements _McpState {
  const _$McpStateImpl({
    final List<McpServerConfig> servers = const [],
    final Map<String, List<McpTool>> serverTools = const {},
    final Map<String, McpConnectionState> connectionStates = const {},
    this.activeServerId,
    this.error,
  }) : _servers = servers,
       _serverTools = serverTools,
       _connectionStates = connectionStates;

  final List<McpServerConfig> _servers;
  @override
  @JsonKey()
  List<McpServerConfig> get servers {
    if (_servers is EqualUnmodifiableListView) return _servers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_servers);
  }

  final Map<String, List<McpTool>> _serverTools;
  @override
  @JsonKey()
  Map<String, List<McpTool>> get serverTools {
    if (_serverTools is EqualUnmodifiableMapView) return _serverTools;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_serverTools);
  }

  final Map<String, McpConnectionState> _connectionStates;
  @override
  @JsonKey()
  Map<String, McpConnectionState> get connectionStates {
    if (_connectionStates is EqualUnmodifiableMapView) return _connectionStates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_connectionStates);
  }

  @override
  final String? activeServerId;
  @override
  final String? error;

  @override
  String toString() {
    return 'McpState(servers: $servers, serverTools: $serverTools, connectionStates: $connectionStates, activeServerId: $activeServerId, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$McpStateImpl &&
            const DeepCollectionEquality().equals(other._servers, _servers) &&
            const DeepCollectionEquality().equals(
              other._serverTools,
              _serverTools,
            ) &&
            const DeepCollectionEquality().equals(
              other._connectionStates,
              _connectionStates,
            ) &&
            (identical(other.activeServerId, activeServerId) ||
                other.activeServerId == activeServerId) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_servers),
    const DeepCollectionEquality().hash(_serverTools),
    const DeepCollectionEquality().hash(_connectionStates),
    activeServerId,
    error,
  );

  /// Create a copy of McpState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$McpStateImplCopyWith<_$McpStateImpl> get copyWith =>
      __$$McpStateImplCopyWithImpl<_$McpStateImpl>(this, _$identity);
}

abstract class _McpState implements McpState {
  const factory _McpState({
    final List<McpServerConfig> servers,
    final Map<String, List<McpTool>> serverTools,
    final Map<String, McpConnectionState> connectionStates,
    final String? activeServerId,
    final String? error,
  }) = _$McpStateImpl;

  @override
  List<McpServerConfig> get servers;
  @override
  Map<String, List<McpTool>> get serverTools;
  @override
  Map<String, McpConnectionState> get connectionStates;
  @override
  String? get activeServerId;
  @override
  String? get error;

  /// Create a copy of McpState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$McpStateImplCopyWith<_$McpStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
