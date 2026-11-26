import 'package:json_annotation/json_annotation.dart';

part 'update_user_dto.model.g.dart';

@JsonSerializable()
class UpdateUserDtoModel {
  final int? sentenceLevel;

  const UpdateUserDtoModel({this.sentenceLevel});

  factory UpdateUserDtoModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserDtoModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateUserDtoModelToJson(this);
}
