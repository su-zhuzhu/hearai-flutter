import 'package:json_annotation/json_annotation.dart';

part 'user_dto.model.g.dart';

@JsonSerializable()
class UserDtoModel {
  final String nickname;
  final int sentenceLevel;
  final DateTime createdAt;

  UserDtoModel({
    required this.nickname,
    required this.sentenceLevel,
    required this.createdAt,
  });

  factory UserDtoModel.fromJson(Map<String, dynamic> json) =>
      _$UserDtoModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserDtoModelToJson(this);
}
