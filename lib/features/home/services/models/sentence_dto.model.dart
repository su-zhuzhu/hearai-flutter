import 'package:json_annotation/json_annotation.dart';

part 'sentence_dto.model.g.dart';

@JsonSerializable()
class SentenceDtoModel {
  final String taskId;
  final List<String> tokenizeWords;
  final String translation;
  final String? pronUrl;

  SentenceDtoModel({
    required this.taskId,
    required this.tokenizeWords,
    required this.translation,
    this.pronUrl,
  });

  factory SentenceDtoModel.fromJson(Map<String, dynamic> json) =>
      _$SentenceDtoModelFromJson(json);

  Map<String, dynamic> toJson() => _$SentenceDtoModelToJson(this);
}
