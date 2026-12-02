import 'package:json_annotation/json_annotation.dart';

part 'report_sentence_dto.g.dart';

@JsonSerializable()
class ReportSentenceDto {
  final String taskId;
  final int hintCount;
  final int thinkingTime;

  ReportSentenceDto({
    required this.taskId,
    required this.hintCount,
    required this.thinkingTime,
  });

  factory ReportSentenceDto.fromJson(Map<String, dynamic> json) =>
      _$ReportSentenceDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ReportSentenceDtoToJson(this);
}
