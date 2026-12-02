import 'package:json_annotation/json_annotation.dart';

part 'sign_info.g.dart';

@JsonSerializable()
class SignInfo {
  final String accessToken;
  final bool newUser;

  SignInfo({required this.accessToken, required this.newUser});

  factory SignInfo.fromJson(Map<String, dynamic> json) =>
      _$SignInfoFromJson(json);

  Map<String, dynamic> toJson() => _$SignInfoToJson(this);
}
