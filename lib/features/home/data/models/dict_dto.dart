import 'package:json_annotation/json_annotation.dart';

part 'dict_dto.g.dart';

@JsonSerializable()
class DictDto {
  final String word;
  final String translation;
  final String ukPhonetic;
  final String usPhonetic;
  final String? ukPronUrl;
  final String? usPronUrl;

  DictDto({
    required this.word,
    required this.translation,
    required this.ukPhonetic,
    required this.usPhonetic,
    this.ukPronUrl,
    this.usPronUrl,
  });

  factory DictDto.fromJson(Map<String, dynamic> json) =>
      _$DictDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DictDtoToJson(this);
}
