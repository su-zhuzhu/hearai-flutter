// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_sentence_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportSentenceDto _$ReportSentenceDtoFromJson(Map<String, dynamic> json) =>
    ReportSentenceDto(
      taskId: json['taskId'] as String,
      hintCount: (json['hintCount'] as num).toInt(),
      thinkingTime: (json['thinkingTime'] as num).toInt(),
    );

Map<String, dynamic> _$ReportSentenceDtoToJson(ReportSentenceDto instance) =>
    <String, dynamic>{
      'taskId': instance.taskId,
      'hintCount': instance.hintCount,
      'thinkingTime': instance.thinkingTime,
    };
