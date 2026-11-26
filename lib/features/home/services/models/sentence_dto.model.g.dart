// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentence_dto.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SentenceDtoModel _$SentenceDtoModelFromJson(Map<String, dynamic> json) =>
    SentenceDtoModel(
      taskId: json['taskId'] as String,
      tokenizeWords: (json['tokenizeWords'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      translation: json['translation'] as String,
      pronUrl: json['pronUrl'] as String?,
    );

Map<String, dynamic> _$SentenceDtoModelToJson(SentenceDtoModel instance) =>
    <String, dynamic>{
      'taskId': instance.taskId,
      'tokenizeWords': instance.tokenizeWords,
      'translation': instance.translation,
      'pronUrl': instance.pronUrl,
    };
