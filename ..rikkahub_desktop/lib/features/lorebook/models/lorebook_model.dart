import 'package:freezed_annotation/freezed_annotation.dart';

part 'lorebook_model.freezed.dart';
part 'lorebook_model.g.dart';

enum InjectionPosition {
  beforeSystemPrompt,
  afterSystemPrompt,
  topOfChat,
  bottomOfChat,
  atDepth,
}

@freezed
class LorebookEntry with _$LorebookEntry {
  const factory LorebookEntry({
    required String id,
    required String content,
    @Default([]) List<String> keywords,
    String? regexPattern,
    @Default(false) bool useRegex,
    @Default(InjectionPosition.topOfChat) InjectionPosition position,
    int? depth,
    @Default(0) int priority,
    @Default(100) int scanDepth,
    @Default(true) bool caseSensitive,
    @Default(false) bool alwaysActive,
    DateTime? createdAt,
    String? comment,
  }) = _LorebookEntry;

  factory LorebookEntry.fromJson(Map<String, dynamic> json) =>
      _$LorebookEntryFromJson(json);

  factory LorebookEntry.create({required String id, required String content}) {
    return LorebookEntry(
      id: id,
      content: content,
      createdAt: DateTime.now(),
    );
  }
}

@freezed
class Lorebook with _$Lorebook {
  const factory Lorebook({
    required String id,
    required String name,
    String? description,
    @Default([]) List<LorebookEntry> entries,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Lorebook;

  factory Lorebook.fromJson(Map<String, dynamic> json) =>
      _$LorebookFromJson(json);

  factory Lorebook.create({required String id, required String name}) {
    final now = DateTime.now();
    return Lorebook(
      id: id,
      name: name,
      createdAt: now,
      updatedAt: now,
    );
  }
}
