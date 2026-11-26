// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_sentence_dto.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportSentenceDtoModel _$ReportSentenceDtoModelFromJson(
  Map<String, dynamic> json,
) => ReportSentenceDtoModel(
  taskId: json['taskId'] as String,
  hintCount: (json['hintCount'] as num).toInt(),
  thinkingTime: (json['thinkingTime'] as num).toInt(),
);

Map<String, dynamic> _$ReportSentenceDtoModelToJson(
  ReportSentenceDtoModel instance,
) => <String, dynamic>{
  'taskId': instance.taskId,
  'hintCount': instance.hintCount,
  'thinkingTime': instance.thinkingTime,
};
