// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivityDto _$ActivityDtoFromJson(Map<String, dynamic> json) => ActivityDto(
  name: json['name'] as String,
  desc: json['desc'] as String,
  cover: json['cover'] as String,
  startDate: json['startDate'] == null
      ? null
      : DateTime.parse(json['startDate'] as String),
  endDate: json['endDate'] == null
      ? null
      : DateTime.parse(json['endDate'] as String),
  sentenceCount: (json['sentenceCount'] as num).toInt(),
  learntCount: (json['learntCount'] as num).toInt(),
);

Map<String, dynamic> _$ActivityDtoToJson(ActivityDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'desc': instance.desc,
      'cover': instance.cover,
      'startDate': instance.startDate?.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
      'sentenceCount': instance.sentenceCount,
      'learntCount': instance.learntCount,
    };
