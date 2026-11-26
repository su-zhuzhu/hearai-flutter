// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserDtoModel _$UserDtoModelFromJson(Map<String, dynamic> json) => UserDtoModel(
  nickname: json['nickname'] as String,
  sentenceLevel: (json['sentenceLevel'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$UserDtoModelToJson(UserDtoModel instance) =>
    <String, dynamic>{
      'nickname': instance.nickname,
      'sentenceLevel': instance.sentenceLevel,
      'createdAt': instance.createdAt.toIso8601String(),
    };
