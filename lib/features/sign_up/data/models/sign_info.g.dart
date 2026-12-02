// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignInfo _$SignInfoFromJson(Map<String, dynamic> json) => SignInfo(
  accessToken: json['accessToken'] as String,
  newUser: json['newUser'] as bool,
);

Map<String, dynamic> _$SignInfoToJson(SignInfo instance) => <String, dynamic>{
  'accessToken': instance.accessToken,
  'newUser': instance.newUser,
};
