import 'package:json_annotation/json_annotation.dart';

part 'dict_dto.model.g.dart';

@JsonSerializable()
class DictDtoModel {
  final String word;
  final String translation;
  final String ukPhonetic;
  final String usPhonetic;
  final String? ukPronUrl;
  final String? usPronUrl;

  DictDtoModel({
    required this.word,
    required this.translation,
    required this.ukPhonetic,
    required this.usPhonetic,
    this.ukPronUrl,
    this.usPronUrl,
  });

  factory DictDtoModel.fromJson(Map<String, dynamic> json) =>
      _$DictDtoModelFromJson(json);

  Map<String, dynamic> toJson() => _$DictDtoModelToJson(this);
}
