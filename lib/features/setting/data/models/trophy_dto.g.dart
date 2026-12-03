// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trophy_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrophyDto _$TrophyDtoFromJson(Map<String, dynamic> json) => TrophyDto(
  trophyType: $enumDecode(_$TrophyTypeEnumMap, json['trophyType']),
  name: json['name'] as String,
  desc: json['desc'] as String,
  progress: (json['progress'] as num).toInt(),
  threshold: (json['threshold'] as num).toInt(),
  isHidden: json['isHidden'] as bool,
  isFinished: json['isFinished'] as bool,
  finishedAt: json['finishedAt'] == null
      ? null
      : DateTime.parse(json['finishedAt'] as String),
  sort: (json['sort'] as num).toInt(),
  completionRate: (json['completionRate'] as num).toInt(),
);

Map<String, dynamic> _$TrophyDtoToJson(TrophyDto instance) => <String, dynamic>{
  'trophyType': _$TrophyTypeEnumMap[instance.trophyType]!,
  'name': instance.name,
  'desc': instance.desc,
  'progress': instance.progress,
  'threshold': instance.threshold,
  'isHidden': instance.isHidden,
  'isFinished': instance.isFinished,
  'finishedAt': instance.finishedAt?.toIso8601String(),
  'sort': instance.sort,
  'completionRate': instance.completionRate,
};

const _$TrophyTypeEnumMap = {
  TrophyType.GOLD: 'GOLD',
  TrophyType.SILVER: 'SILVER',
  TrophyType.BRONZE: 'BRONZE',
};
