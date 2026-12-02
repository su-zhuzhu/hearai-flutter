// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserDto _$UserDtoFromJson(Map<String, dynamic> json) => UserDto(
  nickname: json['nickname'] as String,
  sentenceLevel: (json['sentenceLevel'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$UserDtoToJson(UserDto instance) => <String, dynamic>{
  'nickname': instance.nickname,
  'sentenceLevel': instance.sentenceLevel,
  'createdAt': instance.createdAt.toIso8601String(),
};
