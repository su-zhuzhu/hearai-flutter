import 'package:json_annotation/json_annotation.dart';

part 'sentence_dto.g.dart';

@JsonSerializable()
class SentenceDto {
  final String taskId;
  final List<String> tokenizeWords;
  final String translation;
  final String? pronUrl;

  SentenceDto({
    required this.taskId,
    required this.tokenizeWords,
    required this.translation,
    this.pronUrl,
  });

  factory SentenceDto.fromJson(Map<String, dynamic> json) =>
      _$SentenceDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SentenceDtoToJson(this);
}
