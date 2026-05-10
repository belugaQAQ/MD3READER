// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assistant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Assistant _$AssistantFromJson(Map<String, dynamic> json) {
  return _Assistant.fromJson(json);
}

/// @nodoc
mixin _$Assistant {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  bool get useAssistantAvatar => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  String get systemPrompt => throw _privateConstructorUsedError;
  double? get temperature => throw _privateConstructorUsedError;
  double? get topP => throw _privateConstructorUsedError;
  int get contextMessageSize => throw _privateConstructorUsedError;
  bool get streamOutput => throw _privateConstructorUsedError;
  bool get enableMemory => throw _privateConstructorUsedError;
  bool get useGlobalMemory => throw _privateConstructorUsedError;
  bool get enableRecentChatsReference => throw _privateConstructorUsedError;
  String get messageTemplate => throw _privateConstructorUsedError;
  List<PresetMessage> get presetMessages => throw _privateConstructorUsedError;
  List<AssistantRegex> get regexes => throw _privateConstructorUsedError;
  int? get thinkingBudget => throw _privateConstructorUsedError;
  int? get maxTokens => throw _privateConstructorUsedError;
  List<CustomHeader> get customHeaders => throw _privateConstructorUsedError;
  List<CustomBody> get customBodies => throw _privateConstructorUsedError;
  Set<String> get mcpServers => throw _privateConstructorUsedError;
  List<String> get localTools => throw _privateConstructorUsedError;
  String? get background => throw _privateConstructorUsedError;
  double get backgroundOpacity => throw _privateConstructorUsedError;
  Set<String> get modeInjectionIds => throw _privateConstructorUsedError;
  Set<String> get lorebookIds => throw _privateConstructorUsedError;
  Set<String> get enabledSkills => throw _privateConstructorUsedError;
  bool get enableTimeReminder => throw _privateConstructorUsedError;
  String? get modelId => throw _privateConstructorUsedError;
  String? get providerId => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Assistant to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Assistant
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AssistantCopyWith<Assistant> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssistantCopyWith<$Res> {
  factory $AssistantCopyWith(Assistant value, $Res Function(Assistant) then) =
      _$AssistantCopyWithImpl<$Res, Assistant>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    String? avatar,
    bool useAssistantAvatar,
    List<String> tags,
    String systemPrompt,
    double? temperature,
    double? topP,
    int contextMessageSize,
    bool streamOutput,
    bool enableMemory,
    bool useGlobalMemory,
    bool enableRecentChatsReference,
    String messageTemplate,
    List<PresetMessage> presetMessages,
    List<AssistantRegex> regexes,
    int? thinkingBudget,
    int? maxTokens,
    List<CustomHeader> customHeaders,
    List<CustomBody> customBodies,
    Set<String> mcpServers,
    List<String> localTools,
    String? background,
    double backgroundOpacity,
    Set<String> modeInjectionIds,
    Set<String> lorebookIds,
    Set<String> enabledSkills,
    bool enableTimeReminder,
    String? modelId,
    String? providerId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$AssistantCopyWithImpl<$Res, $Val extends Assistant>
    implements $AssistantCopyWith<$Res> {
  _$AssistantCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Assistant
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? avatar = freezed,
    Object? useAssistantAvatar = null,
    Object? tags = null,
    Object? systemPrompt = null,
    Object? temperature = freezed,
    Object? topP = freezed,
    Object? contextMessageSize = null,
    Object? streamOutput = null,
    Object? enableMemory = null,
    Object? useGlobalMemory = null,
    Object? enableRecentChatsReference = null,
    Object? messageTemplate = null,
    Object? presetMessages = null,
    Object? regexes = null,
    Object? thinkingBudget = freezed,
    Object? maxTokens = freezed,
    Object? customHeaders = null,
    Object? customBodies = null,
    Object? mcpServers = null,
    Object? localTools = null,
    Object? background = freezed,
    Object? backgroundOpacity = null,
    Object? modeInjectionIds = null,
    Object? lorebookIds = null,
    Object? enabledSkills = null,
    Object? enableTimeReminder = null,
    Object? modelId = freezed,
    Object? providerId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            avatar: freezed == avatar
                ? _value.avatar
                : avatar // ignore: cast_nullable_to_non_nullable
                      as String?,
            useAssistantAvatar: null == useAssistantAvatar
                ? _value.useAssistantAvatar
                : useAssistantAvatar // ignore: cast_nullable_to_non_nullable
                      as bool,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            systemPrompt: null == systemPrompt
                ? _value.systemPrompt
                : systemPrompt // ignore: cast_nullable_to_non_nullable
                      as String,
            temperature: freezed == temperature
                ? _value.temperature
                : temperature // ignore: cast_nullable_to_non_nullable
                      as double?,
            topP: freezed == topP
                ? _value.topP
                : topP // ignore: cast_nullable_to_non_nullable
                      as double?,
            contextMessageSize: null == contextMessageSize
                ? _value.contextMessageSize
                : contextMessageSize // ignore: cast_nullable_to_non_nullable
                      as int,
            streamOutput: null == streamOutput
                ? _value.streamOutput
                : streamOutput // ignore: cast_nullable_to_non_nullable
                      as bool,
            enableMemory: null == enableMemory
                ? _value.enableMemory
                : enableMemory // ignore: cast_nullable_to_non_nullable
                      as bool,
            useGlobalMemory: null == useGlobalMemory
                ? _value.useGlobalMemory
                : useGlobalMemory // ignore: cast_nullable_to_non_nullable
                      as bool,
            enableRecentChatsReference: null == enableRecentChatsReference
                ? _value.enableRecentChatsReference
                : enableRecentChatsReference // ignore: cast_nullable_to_non_nullable
                      as bool,
            messageTemplate: null == messageTemplate
                ? _value.messageTemplate
                : messageTemplate // ignore: cast_nullable_to_non_nullable
                      as String,
            presetMessages: null == presetMessages
                ? _value.presetMessages
                : presetMessages // ignore: cast_nullable_to_non_nullable
                      as List<PresetMessage>,
            regexes: null == regexes
                ? _value.regexes
                : regexes // ignore: cast_nullable_to_non_nullable
                      as List<AssistantRegex>,
            thinkingBudget: freezed == thinkingBudget
                ? _value.thinkingBudget
                : thinkingBudget // ignore: cast_nullable_to_non_nullable
                      as int?,
            maxTokens: freezed == maxTokens
                ? _value.maxTokens
                : maxTokens // ignore: cast_nullable_to_non_nullable
                      as int?,
            customHeaders: null == customHeaders
                ? _value.customHeaders
                : customHeaders // ignore: cast_nullable_to_non_nullable
                      as List<CustomHeader>,
            customBodies: null == customBodies
                ? _value.customBodies
                : customBodies // ignore: cast_nullable_to_non_nullable
                      as List<CustomBody>,
            mcpServers: null == mcpServers
                ? _value.mcpServers
                : mcpServers // ignore: cast_nullable_to_non_nullable
                      as Set<String>,
            localTools: null == localTools
                ? _value.localTools
                : localTools // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            background: freezed == background
                ? _value.background
                : background // ignore: cast_nullable_to_non_nullable
                      as String?,
            backgroundOpacity: null == backgroundOpacity
                ? _value.backgroundOpacity
                : backgroundOpacity // ignore: cast_nullable_to_non_nullable
                      as double,
            modeInjectionIds: null == modeInjectionIds
                ? _value.modeInjectionIds
                : modeInjectionIds // ignore: cast_nullable_to_non_nullable
                      as Set<String>,
            lorebookIds: null == lorebookIds
                ? _value.lorebookIds
                : lorebookIds // ignore: cast_nullable_to_non_nullable
                      as Set<String>,
            enabledSkills: null == enabledSkills
                ? _value.enabledSkills
                : enabledSkills // ignore: cast_nullable_to_non_nullable
                      as Set<String>,
            enableTimeReminder: null == enableTimeReminder
                ? _value.enableTimeReminder
                : enableTimeReminder // ignore: cast_nullable_to_non_nullable
                      as bool,
            modelId: freezed == modelId
                ? _value.modelId
                : modelId // ignore: cast_nullable_to_non_nullable
                      as String?,
            providerId: freezed == providerId
                ? _value.providerId
                : providerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AssistantImplCopyWith<$Res>
    implements $AssistantCopyWith<$Res> {
  factory _$$AssistantImplCopyWith(
    _$AssistantImpl value,
    $Res Function(_$AssistantImpl) then,
  ) = __$$AssistantImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    String? avatar,
    bool useAssistantAvatar,
    List<String> tags,
    String systemPrompt,
    double? temperature,
    double? topP,
    int contextMessageSize,
    bool streamOutput,
    bool enableMemory,
    bool useGlobalMemory,
    bool enableRecentChatsReference,
    String messageTemplate,
    List<PresetMessage> presetMessages,
    List<AssistantRegex> regexes,
    int? thinkingBudget,
    int? maxTokens,
    List<CustomHeader> customHeaders,
    List<CustomBody> customBodies,
    Set<String> mcpServers,
    List<String> localTools,
    String? background,
    double backgroundOpacity,
    Set<String> modeInjectionIds,
    Set<String> lorebookIds,
    Set<String> enabledSkills,
    bool enableTimeReminder,
    String? modelId,
    String? providerId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$AssistantImplCopyWithImpl<$Res>
    extends _$AssistantCopyWithImpl<$Res, _$AssistantImpl>
    implements _$$AssistantImplCopyWith<$Res> {
  __$$AssistantImplCopyWithImpl(
    _$AssistantImpl _value,
    $Res Function(_$AssistantImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Assistant
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? avatar = freezed,
    Object? useAssistantAvatar = null,
    Object? tags = null,
    Object? systemPrompt = null,
    Object? temperature = freezed,
    Object? topP = freezed,
    Object? contextMessageSize = null,
    Object? streamOutput = null,
    Object? enableMemory = null,
    Object? useGlobalMemory = null,
    Object? enableRecentChatsReference = null,
    Object? messageTemplate = null,
    Object? presetMessages = null,
    Object? regexes = null,
    Object? thinkingBudget = freezed,
    Object? maxTokens = freezed,
    Object? customHeaders = null,
    Object? customBodies = null,
    Object? mcpServers = null,
    Object? localTools = null,
    Object? background = freezed,
    Object? backgroundOpacity = null,
    Object? modeInjectionIds = null,
    Object? lorebookIds = null,
    Object? enabledSkills = null,
    Object? enableTimeReminder = null,
    Object? modelId = freezed,
    Object? providerId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$AssistantImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        avatar: freezed == avatar
            ? _value.avatar
            : avatar // ignore: cast_nullable_to_non_nullable
                  as String?,
        useAssistantAvatar: null == useAssistantAvatar
            ? _value.useAssistantAvatar
            : useAssistantAvatar // ignore: cast_nullable_to_non_nullable
                  as bool,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        systemPrompt: null == systemPrompt
            ? _value.systemPrompt
            : systemPrompt // ignore: cast_nullable_to_non_nullable
                  as String,
        temperature: freezed == temperature
            ? _value.temperature
            : temperature // ignore: cast_nullable_to_non_nullable
                  as double?,
        topP: freezed == topP
            ? _value.topP
            : topP // ignore: cast_nullable_to_non_nullable
                  as double?,
        contextMessageSize: null == contextMessageSize
            ? _value.contextMessageSize
            : contextMessageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        streamOutput: null == streamOutput
            ? _value.streamOutput
            : streamOutput // ignore: cast_nullable_to_non_nullable
                  as bool,
        enableMemory: null == enableMemory
            ? _value.enableMemory
            : enableMemory // ignore: cast_nullable_to_non_nullable
                  as bool,
        useGlobalMemory: null == useGlobalMemory
            ? _value.useGlobalMemory
            : useGlobalMemory // ignore: cast_nullable_to_non_nullable
                  as bool,
        enableRecentChatsReference: null == enableRecentChatsReference
            ? _value.enableRecentChatsReference
            : enableRecentChatsReference // ignore: cast_nullable_to_non_nullable
                  as bool,
        messageTemplate: null == messageTemplate
            ? _value.messageTemplate
            : messageTemplate // ignore: cast_nullable_to_non_nullable
                  as String,
        presetMessages: null == presetMessages
            ? _value._presetMessages
            : presetMessages // ignore: cast_nullable_to_non_nullable
                  as List<PresetMessage>,
        regexes: null == regexes
            ? _value._regexes
            : regexes // ignore: cast_nullable_to_non_nullable
                  as List<AssistantRegex>,
        thinkingBudget: freezed == thinkingBudget
            ? _value.thinkingBudget
            : thinkingBudget // ignore: cast_nullable_to_non_nullable
                  as int?,
        maxTokens: freezed == maxTokens
            ? _value.maxTokens
            : maxTokens // ignore: cast_nullable_to_non_nullable
                  as int?,
        customHeaders: null == customHeaders
            ? _value._customHeaders
            : customHeaders // ignore: cast_nullable_to_non_nullable
                  as List<CustomHeader>,
        customBodies: null == customBodies
            ? _value._customBodies
            : customBodies // ignore: cast_nullable_to_non_nullable
                  as List<CustomBody>,
        mcpServers: null == mcpServers
            ? _value._mcpServers
            : mcpServers // ignore: cast_nullable_to_non_nullable
                  as Set<String>,
        localTools: null == localTools
            ? _value._localTools
            : localTools // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        background: freezed == background
            ? _value.background
            : background // ignore: cast_nullable_to_non_nullable
                  as String?,
        backgroundOpacity: null == backgroundOpacity
            ? _value.backgroundOpacity
            : backgroundOpacity // ignore: cast_nullable_to_non_nullable
                  as double,
        modeInjectionIds: null == modeInjectionIds
            ? _value._modeInjectionIds
            : modeInjectionIds // ignore: cast_nullable_to_non_nullable
                  as Set<String>,
        lorebookIds: null == lorebookIds
            ? _value._lorebookIds
            : lorebookIds // ignore: cast_nullable_to_non_nullable
                  as Set<String>,
        enabledSkills: null == enabledSkills
            ? _value._enabledSkills
            : enabledSkills // ignore: cast_nullable_to_non_nullable
                  as Set<String>,
        enableTimeReminder: null == enableTimeReminder
            ? _value.enableTimeReminder
            : enableTimeReminder // ignore: cast_nullable_to_non_nullable
                  as bool,
        modelId: freezed == modelId
            ? _value.modelId
            : modelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        providerId: freezed == providerId
            ? _value.providerId
            : providerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AssistantImpl implements _Assistant {
  const _$AssistantImpl({
    required this.id,
    this.name = '',
    this.description,
    this.avatar,
    this.useAssistantAvatar = false,
    final List<String> tags = const [],
    this.systemPrompt = '',
    this.temperature,
    this.topP,
    this.contextMessageSize = 0,
    this.streamOutput = true,
    this.enableMemory = false,
    this.useGlobalMemory = false,
    this.enableRecentChatsReference = false,
    this.messageTemplate = '{{ message }}',
    final List<PresetMessage> presetMessages = const [],
    final List<AssistantRegex> regexes = const [],
    this.thinkingBudget,
    this.maxTokens,
    final List<CustomHeader> customHeaders = const [],
    final List<CustomBody> customBodies = const [],
    final Set<String> mcpServers = const {},
    final List<String> localTools = const ['time_info'],
    this.background,
    this.backgroundOpacity = 1.0,
    final Set<String> modeInjectionIds = const {},
    final Set<String> lorebookIds = const {},
    final Set<String> enabledSkills = const {},
    this.enableTimeReminder = false,
    this.modelId,
    this.providerId,
    this.createdAt,
    this.updatedAt,
  }) : _tags = tags,
       _presetMessages = presetMessages,
       _regexes = regexes,
       _customHeaders = customHeaders,
       _customBodies = customBodies,
       _mcpServers = mcpServers,
       _localTools = localTools,
       _modeInjectionIds = modeInjectionIds,
       _lorebookIds = lorebookIds,
       _enabledSkills = enabledSkills;

  factory _$AssistantImpl.fromJson(Map<String, dynamic> json) =>
      _$$AssistantImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String name;
  @override
  final String? description;
  @override
  final String? avatar;
  @override
  @JsonKey()
  final bool useAssistantAvatar;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey()
  final String systemPrompt;
  @override
  final double? temperature;
  @override
  final double? topP;
  @override
  @JsonKey()
  final int contextMessageSize;
  @override
  @JsonKey()
  final bool streamOutput;
  @override
  @JsonKey()
  final bool enableMemory;
  @override
  @JsonKey()
  final bool useGlobalMemory;
  @override
  @JsonKey()
  final bool enableRecentChatsReference;
  @override
  @JsonKey()
  final String messageTemplate;
  final List<PresetMessage> _presetMessages;
  @override
  @JsonKey()
  List<PresetMessage> get presetMessages {
    if (_presetMessages is EqualUnmodifiableListView) return _presetMessages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_presetMessages);
  }

  final List<AssistantRegex> _regexes;
  @override
  @JsonKey()
  List<AssistantRegex> get regexes {
    if (_regexes is EqualUnmodifiableListView) return _regexes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_regexes);
  }

  @override
  final int? thinkingBudget;
  @override
  final int? maxTokens;
  final List<CustomHeader> _customHeaders;
  @override
  @JsonKey()
  List<CustomHeader> get customHeaders {
    if (_customHeaders is EqualUnmodifiableListView) return _customHeaders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_customHeaders);
  }

  final List<CustomBody> _customBodies;
  @override
  @JsonKey()
  List<CustomBody> get customBodies {
    if (_customBodies is EqualUnmodifiableListView) return _customBodies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_customBodies);
  }

  final Set<String> _mcpServers;
  @override
  @JsonKey()
  Set<String> get mcpServers {
    if (_mcpServers is EqualUnmodifiableSetView) return _mcpServers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_mcpServers);
  }

  final List<String> _localTools;
  @override
  @JsonKey()
  List<String> get localTools {
    if (_localTools is EqualUnmodifiableListView) return _localTools;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_localTools);
  }

  @override
  final String? background;
  @override
  @JsonKey()
  final double backgroundOpacity;
  final Set<String> _modeInjectionIds;
  @override
  @JsonKey()
  Set<String> get modeInjectionIds {
    if (_modeInjectionIds is EqualUnmodifiableSetView) return _modeInjectionIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_modeInjectionIds);
  }

  final Set<String> _lorebookIds;
  @override
  @JsonKey()
  Set<String> get lorebookIds {
    if (_lorebookIds is EqualUnmodifiableSetView) return _lorebookIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_lorebookIds);
  }

  final Set<String> _enabledSkills;
  @override
  @JsonKey()
  Set<String> get enabledSkills {
    if (_enabledSkills is EqualUnmodifiableSetView) return _enabledSkills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_enabledSkills);
  }

  @override
  @JsonKey()
  final bool enableTimeReminder;
  @override
  final String? modelId;
  @override
  final String? providerId;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Assistant(id: $id, name: $name, description: $description, avatar: $avatar, useAssistantAvatar: $useAssistantAvatar, tags: $tags, systemPrompt: $systemPrompt, temperature: $temperature, topP: $topP, contextMessageSize: $contextMessageSize, streamOutput: $streamOutput, enableMemory: $enableMemory, useGlobalMemory: $useGlobalMemory, enableRecentChatsReference: $enableRecentChatsReference, messageTemplate: $messageTemplate, presetMessages: $presetMessages, regexes: $regexes, thinkingBudget: $thinkingBudget, maxTokens: $maxTokens, customHeaders: $customHeaders, customBodies: $customBodies, mcpServers: $mcpServers, localTools: $localTools, background: $background, backgroundOpacity: $backgroundOpacity, modeInjectionIds: $modeInjectionIds, lorebookIds: $lorebookIds, enabledSkills: $enabledSkills, enableTimeReminder: $enableTimeReminder, modelId: $modelId, providerId: $providerId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssistantImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.useAssistantAvatar, useAssistantAvatar) ||
                other.useAssistantAvatar == useAssistantAvatar) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.systemPrompt, systemPrompt) ||
                other.systemPrompt == systemPrompt) &&
            (identical(other.temperature, temperature) ||
                other.temperature == temperature) &&
            (identical(other.topP, topP) || other.topP == topP) &&
            (identical(other.contextMessageSize, contextMessageSize) ||
                other.contextMessageSize == contextMessageSize) &&
            (identical(other.streamOutput, streamOutput) ||
                other.streamOutput == streamOutput) &&
            (identical(other.enableMemory, enableMemory) ||
                other.enableMemory == enableMemory) &&
            (identical(other.useGlobalMemory, useGlobalMemory) ||
                other.useGlobalMemory == useGlobalMemory) &&
            (identical(
                  other.enableRecentChatsReference,
                  enableRecentChatsReference,
                ) ||
                other.enableRecentChatsReference ==
                    enableRecentChatsReference) &&
            (identical(other.messageTemplate, messageTemplate) ||
                other.messageTemplate == messageTemplate) &&
            const DeepCollectionEquality().equals(
              other._presetMessages,
              _presetMessages,
            ) &&
            const DeepCollectionEquality().equals(other._regexes, _regexes) &&
            (identical(other.thinkingBudget, thinkingBudget) ||
                other.thinkingBudget == thinkingBudget) &&
            (identical(other.maxTokens, maxTokens) ||
                other.maxTokens == maxTokens) &&
            const DeepCollectionEquality().equals(
              other._customHeaders,
              _customHeaders,
            ) &&
            const DeepCollectionEquality().equals(
              other._customBodies,
              _customBodies,
            ) &&
            const DeepCollectionEquality().equals(
              other._mcpServers,
              _mcpServers,
            ) &&
            const DeepCollectionEquality().equals(
              other._localTools,
              _localTools,
            ) &&
            (identical(other.background, background) ||
                other.background == background) &&
            (identical(other.backgroundOpacity, backgroundOpacity) ||
                other.backgroundOpacity == backgroundOpacity) &&
            const DeepCollectionEquality().equals(
              other._modeInjectionIds,
              _modeInjectionIds,
            ) &&
            const DeepCollectionEquality().equals(
              other._lorebookIds,
              _lorebookIds,
            ) &&
            const DeepCollectionEquality().equals(
              other._enabledSkills,
              _enabledSkills,
            ) &&
            (identical(other.enableTimeReminder, enableTimeReminder) ||
                other.enableTimeReminder == enableTimeReminder) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
            (identical(other.providerId, providerId) ||
                other.providerId == providerId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    description,
    avatar,
    useAssistantAvatar,
    const DeepCollectionEquality().hash(_tags),
    systemPrompt,
    temperature,
    topP,
    contextMessageSize,
    streamOutput,
    enableMemory,
    useGlobalMemory,
    enableRecentChatsReference,
    messageTemplate,
    const DeepCollectionEquality().hash(_presetMessages),
    const DeepCollectionEquality().hash(_regexes),
    thinkingBudget,
    maxTokens,
    const DeepCollectionEquality().hash(_customHeaders),
    const DeepCollectionEquality().hash(_customBodies),
    const DeepCollectionEquality().hash(_mcpServers),
    const DeepCollectionEquality().hash(_localTools),
    background,
    backgroundOpacity,
    const DeepCollectionEquality().hash(_modeInjectionIds),
    const DeepCollectionEquality().hash(_lorebookIds),
    const DeepCollectionEquality().hash(_enabledSkills),
    enableTimeReminder,
    modelId,
    providerId,
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of Assistant
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssistantImplCopyWith<_$AssistantImpl> get copyWith =>
      __$$AssistantImplCopyWithImpl<_$AssistantImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AssistantImplToJson(this);
  }
}

abstract class _Assistant implements Assistant {
  const factory _Assistant({
    required final String id,
    final String name,
    final String? description,
    final String? avatar,
    final bool useAssistantAvatar,
    final List<String> tags,
    final String systemPrompt,
    final double? temperature,
    final double? topP,
    final int contextMessageSize,
    final bool streamOutput,
    final bool enableMemory,
    final bool useGlobalMemory,
    final bool enableRecentChatsReference,
    final String messageTemplate,
    final List<PresetMessage> presetMessages,
    final List<AssistantRegex> regexes,
    final int? thinkingBudget,
    final int? maxTokens,
    final List<CustomHeader> customHeaders,
    final List<CustomBody> customBodies,
    final Set<String> mcpServers,
    final List<String> localTools,
    final String? background,
    final double backgroundOpacity,
    final Set<String> modeInjectionIds,
    final Set<String> lorebookIds,
    final Set<String> enabledSkills,
    final bool enableTimeReminder,
    final String? modelId,
    final String? providerId,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$AssistantImpl;

  factory _Assistant.fromJson(Map<String, dynamic> json) =
      _$AssistantImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  String? get avatar;
  @override
  bool get useAssistantAvatar;
  @override
  List<String> get tags;
  @override
  String get systemPrompt;
  @override
  double? get temperature;
  @override
  double? get topP;
  @override
  int get contextMessageSize;
  @override
  bool get streamOutput;
  @override
  bool get enableMemory;
  @override
  bool get useGlobalMemory;
  @override
  bool get enableRecentChatsReference;
  @override
  String get messageTemplate;
  @override
  List<PresetMessage> get presetMessages;
  @override
  List<AssistantRegex> get regexes;
  @override
  int? get thinkingBudget;
  @override
  int? get maxTokens;
  @override
  List<CustomHeader> get customHeaders;
  @override
  List<CustomBody> get customBodies;
  @override
  Set<String> get mcpServers;
  @override
  List<String> get localTools;
  @override
  String? get background;
  @override
  double get backgroundOpacity;
  @override
  Set<String> get modeInjectionIds;
  @override
  Set<String> get lorebookIds;
  @override
  Set<String> get enabledSkills;
  @override
  bool get enableTimeReminder;
  @override
  String? get modelId;
  @override
  String? get providerId;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of Assistant
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssistantImplCopyWith<_$AssistantImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PresetMessage _$PresetMessageFromJson(Map<String, dynamic> json) {
  return _PresetMessage.fromJson(json);
}

/// @nodoc
mixin _$PresetMessage {
  String get id => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;

  /// Serializes this PresetMessage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PresetMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PresetMessageCopyWith<PresetMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PresetMessageCopyWith<$Res> {
  factory $PresetMessageCopyWith(
    PresetMessage value,
    $Res Function(PresetMessage) then,
  ) = _$PresetMessageCopyWithImpl<$Res, PresetMessage>;
  @useResult
  $Res call({String id, String role, String content});
}

/// @nodoc
class _$PresetMessageCopyWithImpl<$Res, $Val extends PresetMessage>
    implements $PresetMessageCopyWith<$Res> {
  _$PresetMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PresetMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? role = null, Object? content = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PresetMessageImplCopyWith<$Res>
    implements $PresetMessageCopyWith<$Res> {
  factory _$$PresetMessageImplCopyWith(
    _$PresetMessageImpl value,
    $Res Function(_$PresetMessageImpl) then,
  ) = __$$PresetMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String role, String content});
}

/// @nodoc
class __$$PresetMessageImplCopyWithImpl<$Res>
    extends _$PresetMessageCopyWithImpl<$Res, _$PresetMessageImpl>
    implements _$$PresetMessageImplCopyWith<$Res> {
  __$$PresetMessageImplCopyWithImpl(
    _$PresetMessageImpl _value,
    $Res Function(_$PresetMessageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PresetMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? role = null, Object? content = null}) {
    return _then(
      _$PresetMessageImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PresetMessageImpl implements _PresetMessage {
  const _$PresetMessageImpl({
    required this.id,
    required this.role,
    required this.content,
  });

  factory _$PresetMessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$PresetMessageImplFromJson(json);

  @override
  final String id;
  @override
  final String role;
  @override
  final String content;

  @override
  String toString() {
    return 'PresetMessage(id: $id, role: $role, content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PresetMessageImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.content, content) || other.content == content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, role, content);

  /// Create a copy of PresetMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PresetMessageImplCopyWith<_$PresetMessageImpl> get copyWith =>
      __$$PresetMessageImplCopyWithImpl<_$PresetMessageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PresetMessageImplToJson(this);
  }
}

abstract class _PresetMessage implements PresetMessage {
  const factory _PresetMessage({
    required final String id,
    required final String role,
    required final String content,
  }) = _$PresetMessageImpl;

  factory _PresetMessage.fromJson(Map<String, dynamic> json) =
      _$PresetMessageImpl.fromJson;

  @override
  String get id;
  @override
  String get role;
  @override
  String get content;

  /// Create a copy of PresetMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PresetMessageImplCopyWith<_$PresetMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AssistantRegex _$AssistantRegexFromJson(Map<String, dynamic> json) {
  return _AssistantRegex.fromJson(json);
}

/// @nodoc
mixin _$AssistantRegex {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;
  String get findRegex => throw _privateConstructorUsedError;
  String get replaceString => throw _privateConstructorUsedError;
  Set<AssistantAffectScope> get affectingScope =>
      throw _privateConstructorUsedError;
  bool get visualOnly => throw _privateConstructorUsedError;

  /// Serializes this AssistantRegex to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AssistantRegex
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AssistantRegexCopyWith<AssistantRegex> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssistantRegexCopyWith<$Res> {
  factory $AssistantRegexCopyWith(
    AssistantRegex value,
    $Res Function(AssistantRegex) then,
  ) = _$AssistantRegexCopyWithImpl<$Res, AssistantRegex>;
  @useResult
  $Res call({
    String id,
    String name,
    bool enabled,
    String findRegex,
    String replaceString,
    Set<AssistantAffectScope> affectingScope,
    bool visualOnly,
  });
}

/// @nodoc
class _$AssistantRegexCopyWithImpl<$Res, $Val extends AssistantRegex>
    implements $AssistantRegexCopyWith<$Res> {
  _$AssistantRegexCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AssistantRegex
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? enabled = null,
    Object? findRegex = null,
    Object? replaceString = null,
    Object? affectingScope = null,
    Object? visualOnly = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            findRegex: null == findRegex
                ? _value.findRegex
                : findRegex // ignore: cast_nullable_to_non_nullable
                      as String,
            replaceString: null == replaceString
                ? _value.replaceString
                : replaceString // ignore: cast_nullable_to_non_nullable
                      as String,
            affectingScope: null == affectingScope
                ? _value.affectingScope
                : affectingScope // ignore: cast_nullable_to_non_nullable
                      as Set<AssistantAffectScope>,
            visualOnly: null == visualOnly
                ? _value.visualOnly
                : visualOnly // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AssistantRegexImplCopyWith<$Res>
    implements $AssistantRegexCopyWith<$Res> {
  factory _$$AssistantRegexImplCopyWith(
    _$AssistantRegexImpl value,
    $Res Function(_$AssistantRegexImpl) then,
  ) = __$$AssistantRegexImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    bool enabled,
    String findRegex,
    String replaceString,
    Set<AssistantAffectScope> affectingScope,
    bool visualOnly,
  });
}

/// @nodoc
class __$$AssistantRegexImplCopyWithImpl<$Res>
    extends _$AssistantRegexCopyWithImpl<$Res, _$AssistantRegexImpl>
    implements _$$AssistantRegexImplCopyWith<$Res> {
  __$$AssistantRegexImplCopyWithImpl(
    _$AssistantRegexImpl _value,
    $Res Function(_$AssistantRegexImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AssistantRegex
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? enabled = null,
    Object? findRegex = null,
    Object? replaceString = null,
    Object? affectingScope = null,
    Object? visualOnly = null,
  }) {
    return _then(
      _$AssistantRegexImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        findRegex: null == findRegex
            ? _value.findRegex
            : findRegex // ignore: cast_nullable_to_non_nullable
                  as String,
        replaceString: null == replaceString
            ? _value.replaceString
            : replaceString // ignore: cast_nullable_to_non_nullable
                  as String,
        affectingScope: null == affectingScope
            ? _value._affectingScope
            : affectingScope // ignore: cast_nullable_to_non_nullable
                  as Set<AssistantAffectScope>,
        visualOnly: null == visualOnly
            ? _value.visualOnly
            : visualOnly // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AssistantRegexImpl implements _AssistantRegex {
  const _$AssistantRegexImpl({
    required this.id,
    this.name = '',
    this.enabled = true,
    this.findRegex = '',
    this.replaceString = '',
    final Set<AssistantAffectScope> affectingScope = const {},
    this.visualOnly = false,
  }) : _affectingScope = affectingScope;

  factory _$AssistantRegexImpl.fromJson(Map<String, dynamic> json) =>
      _$$AssistantRegexImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey()
  final String findRegex;
  @override
  @JsonKey()
  final String replaceString;
  final Set<AssistantAffectScope> _affectingScope;
  @override
  @JsonKey()
  Set<AssistantAffectScope> get affectingScope {
    if (_affectingScope is EqualUnmodifiableSetView) return _affectingScope;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_affectingScope);
  }

  @override
  @JsonKey()
  final bool visualOnly;

  @override
  String toString() {
    return 'AssistantRegex(id: $id, name: $name, enabled: $enabled, findRegex: $findRegex, replaceString: $replaceString, affectingScope: $affectingScope, visualOnly: $visualOnly)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssistantRegexImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.findRegex, findRegex) ||
                other.findRegex == findRegex) &&
            (identical(other.replaceString, replaceString) ||
                other.replaceString == replaceString) &&
            const DeepCollectionEquality().equals(
              other._affectingScope,
              _affectingScope,
            ) &&
            (identical(other.visualOnly, visualOnly) ||
                other.visualOnly == visualOnly));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    enabled,
    findRegex,
    replaceString,
    const DeepCollectionEquality().hash(_affectingScope),
    visualOnly,
  );

  /// Create a copy of AssistantRegex
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssistantRegexImplCopyWith<_$AssistantRegexImpl> get copyWith =>
      __$$AssistantRegexImplCopyWithImpl<_$AssistantRegexImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AssistantRegexImplToJson(this);
  }
}

abstract class _AssistantRegex implements AssistantRegex {
  const factory _AssistantRegex({
    required final String id,
    final String name,
    final bool enabled,
    final String findRegex,
    final String replaceString,
    final Set<AssistantAffectScope> affectingScope,
    final bool visualOnly,
  }) = _$AssistantRegexImpl;

  factory _AssistantRegex.fromJson(Map<String, dynamic> json) =
      _$AssistantRegexImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  bool get enabled;
  @override
  String get findRegex;
  @override
  String get replaceString;
  @override
  Set<AssistantAffectScope> get affectingScope;
  @override
  bool get visualOnly;

  /// Create a copy of AssistantRegex
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssistantRegexImplCopyWith<_$AssistantRegexImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CustomHeader _$CustomHeaderFromJson(Map<String, dynamic> json) {
  return _CustomHeader.fromJson(json);
}

/// @nodoc
mixin _$CustomHeader {
  String get key => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;

  /// Serializes this CustomHeader to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CustomHeader
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomHeaderCopyWith<CustomHeader> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomHeaderCopyWith<$Res> {
  factory $CustomHeaderCopyWith(
    CustomHeader value,
    $Res Function(CustomHeader) then,
  ) = _$CustomHeaderCopyWithImpl<$Res, CustomHeader>;
  @useResult
  $Res call({String key, String value});
}

/// @nodoc
class _$CustomHeaderCopyWithImpl<$Res, $Val extends CustomHeader>
    implements $CustomHeaderCopyWith<$Res> {
  _$CustomHeaderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CustomHeader
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? key = null, Object? value = null}) {
    return _then(
      _value.copyWith(
            key: null == key
                ? _value.key
                : key // ignore: cast_nullable_to_non_nullable
                      as String,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CustomHeaderImplCopyWith<$Res>
    implements $CustomHeaderCopyWith<$Res> {
  factory _$$CustomHeaderImplCopyWith(
    _$CustomHeaderImpl value,
    $Res Function(_$CustomHeaderImpl) then,
  ) = __$$CustomHeaderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String key, String value});
}

/// @nodoc
class __$$CustomHeaderImplCopyWithImpl<$Res>
    extends _$CustomHeaderCopyWithImpl<$Res, _$CustomHeaderImpl>
    implements _$$CustomHeaderImplCopyWith<$Res> {
  __$$CustomHeaderImplCopyWithImpl(
    _$CustomHeaderImpl _value,
    $Res Function(_$CustomHeaderImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CustomHeader
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? key = null, Object? value = null}) {
    return _then(
      _$CustomHeaderImpl(
        key: null == key
            ? _value.key
            : key // ignore: cast_nullable_to_non_nullable
                  as String,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomHeaderImpl implements _CustomHeader {
  const _$CustomHeaderImpl({required this.key, required this.value});

  factory _$CustomHeaderImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomHeaderImplFromJson(json);

  @override
  final String key;
  @override
  final String value;

  @override
  String toString() {
    return 'CustomHeader(key: $key, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomHeaderImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.value, value) || other.value == value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, key, value);

  /// Create a copy of CustomHeader
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomHeaderImplCopyWith<_$CustomHeaderImpl> get copyWith =>
      __$$CustomHeaderImplCopyWithImpl<_$CustomHeaderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomHeaderImplToJson(this);
  }
}

abstract class _CustomHeader implements CustomHeader {
  const factory _CustomHeader({
    required final String key,
    required final String value,
  }) = _$CustomHeaderImpl;

  factory _CustomHeader.fromJson(Map<String, dynamic> json) =
      _$CustomHeaderImpl.fromJson;

  @override
  String get key;
  @override
  String get value;

  /// Create a copy of CustomHeader
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomHeaderImplCopyWith<_$CustomHeaderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CustomBody _$CustomBodyFromJson(Map<String, dynamic> json) {
  return _CustomBody.fromJson(json);
}

/// @nodoc
mixin _$CustomBody {
  String get key => throw _privateConstructorUsedError;
  dynamic get value => throw _privateConstructorUsedError;

  /// Serializes this CustomBody to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CustomBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomBodyCopyWith<CustomBody> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomBodyCopyWith<$Res> {
  factory $CustomBodyCopyWith(
    CustomBody value,
    $Res Function(CustomBody) then,
  ) = _$CustomBodyCopyWithImpl<$Res, CustomBody>;
  @useResult
  $Res call({String key, dynamic value});
}

/// @nodoc
class _$CustomBodyCopyWithImpl<$Res, $Val extends CustomBody>
    implements $CustomBodyCopyWith<$Res> {
  _$CustomBodyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CustomBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? key = null, Object? value = freezed}) {
    return _then(
      _value.copyWith(
            key: null == key
                ? _value.key
                : key // ignore: cast_nullable_to_non_nullable
                      as String,
            value: freezed == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as dynamic,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CustomBodyImplCopyWith<$Res>
    implements $CustomBodyCopyWith<$Res> {
  factory _$$CustomBodyImplCopyWith(
    _$CustomBodyImpl value,
    $Res Function(_$CustomBodyImpl) then,
  ) = __$$CustomBodyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String key, dynamic value});
}

/// @nodoc
class __$$CustomBodyImplCopyWithImpl<$Res>
    extends _$CustomBodyCopyWithImpl<$Res, _$CustomBodyImpl>
    implements _$$CustomBodyImplCopyWith<$Res> {
  __$$CustomBodyImplCopyWithImpl(
    _$CustomBodyImpl _value,
    $Res Function(_$CustomBodyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CustomBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? key = null, Object? value = freezed}) {
    return _then(
      _$CustomBodyImpl(
        key: null == key
            ? _value.key
            : key // ignore: cast_nullable_to_non_nullable
                  as String,
        value: freezed == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as dynamic,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomBodyImpl implements _CustomBody {
  const _$CustomBodyImpl({required this.key, required this.value});

  factory _$CustomBodyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomBodyImplFromJson(json);

  @override
  final String key;
  @override
  final dynamic value;

  @override
  String toString() {
    return 'CustomBody(key: $key, value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomBodyImpl &&
            (identical(other.key, key) || other.key == key) &&
            const DeepCollectionEquality().equals(other.value, value));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, key, const DeepCollectionEquality().hash(value));

  /// Create a copy of CustomBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomBodyImplCopyWith<_$CustomBodyImpl> get copyWith =>
      __$$CustomBodyImplCopyWithImpl<_$CustomBodyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomBodyImplToJson(this);
  }
}

abstract class _CustomBody implements CustomBody {
  const factory _CustomBody({
    required final String key,
    required final dynamic value,
  }) = _$CustomBodyImpl;

  factory _CustomBody.fromJson(Map<String, dynamic> json) =
      _$CustomBodyImpl.fromJson;

  @override
  String get key;
  @override
  dynamic get value;

  /// Create a copy of CustomBody
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomBodyImplCopyWith<_$CustomBodyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
