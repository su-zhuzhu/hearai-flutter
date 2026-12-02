import 'package:json_annotation/json_annotation.dart';

part 'sign_up_google_dto.g.dart';

@JsonSerializable()
class SignUpGoogleDto {
  final String idToken;

  SignUpGoogleDto({required this.idToken});

  factory SignUpGoogleDto.fromJson(Map<String, dynamic> json) =>
      _$SignUpGoogleDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpGoogleDtoToJson(this);
}
