// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tts_voice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TtsVoiceImpl _$$TtsVoiceImplFromJson(Map<String, dynamic> json) =>
    _$TtsVoiceImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      language:
          $enumDecodeNullable(_$VoiceLanguageEnumMap, json['language']) ??
          VoiceLanguage.enUS,
      gender:
          $enumDecodeNullable(_$VoiceGenderEnumMap, json['gender']) ??
          VoiceGender.neutral,
      previewUrl: json['previewUrl'] as String?,
      isNeural: json['isNeural'] as bool? ?? false,
      sampleRateHertz: (json['sampleRateHertz'] as num?)?.toInt() ?? 0,
      supportedFormats: (json['supportedFormats'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$TtsVoiceImplToJson(_$TtsVoiceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'language': _$VoiceLanguageEnumMap[instance.language]!,
      'gender': _$VoiceGenderEnumMap[instance.gender]!,
      'previewUrl': instance.previewUrl,
      'isNeural': instance.isNeural,
      'sampleRateHertz': instance.sampleRateHertz,
      'supportedFormats': instance.supportedFormats,
      'metadata': instance.metadata,
    };

const _$VoiceLanguageEnumMap = {
  VoiceLanguage.enUS: 'enUS',
  VoiceLanguage.enGB: 'enGB',
  VoiceLanguage.zhCN: 'zhCN',
  VoiceLanguage.zhTW: 'zhTW',
  VoiceLanguage.jaJP: 'jaJP',
  VoiceLanguage.koKR: 'koKR',
  VoiceLanguage.deDE: 'deDE',
  VoiceLanguage.frFR: 'frFR',
  VoiceLanguage.esES: 'esES',
  VoiceLanguage.ptBR: 'ptBR',
  VoiceLanguage.ruRU: 'ruRU',
};

const _$VoiceGenderEnumMap = {
  VoiceGender.male: 'male',
  VoiceGender.female: 'female',
  VoiceGender.neutral: 'neutral',
};
