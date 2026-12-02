import 'package:json_annotation/json_annotation.dart';

part 'sign_up_wechat_dto.g.dart';

@JsonSerializable()
class SignUpWechatDto {
  final String code;

  SignUpWechatDto({required this.code});

  factory SignUpWechatDto.fromJson(Map<String, dynamic> json) =>
      _$SignUpWechatDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpWechatDtoToJson(this);
}
