// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trophy_count.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrophyCount _$TrophyCountFromJson(Map<String, dynamic> json) => TrophyCount(
  GOLD: (json['GOLD'] as num).toInt(),
  SILVER: (json['SILVER'] as num).toInt(),
  BRONZE: (json['BRONZE'] as num).toInt(),
);

Map<String, dynamic> _$TrophyCountToJson(TrophyCount instance) =>
    <String, dynamic>{
      'GOLD': instance.GOLD,
      'SILVER': instance.SILVER,
      'BRONZE': instance.BRONZE,
    };
