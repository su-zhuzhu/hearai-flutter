// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentence_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SentenceDto _$SentenceDtoFromJson(Map<String, dynamic> json) => SentenceDto(
  taskId: json['taskId'] as String,
  tokenizeWords: (json['tokenizeWords'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  translation: json['translation'] as String,
  pronUrl: json['pronUrl'] as String?,
);

Map<String, dynamic> _$SentenceDtoToJson(SentenceDto instance) =>
    <String, dynamic>{
      'taskId': instance.taskId,
      'tokenizeWords': instance.tokenizeWords,
      'translation': instance.translation,
      'pronUrl': instance.pronUrl,
    };
