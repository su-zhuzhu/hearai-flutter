import 'package:json_annotation/json_annotation.dart';

part 'report_sentence_dto.model.g.dart';

@JsonSerializable()
class ReportSentenceDtoModel {
  final String taskId;
  final int hintCount;
  final int thinkingTime;

  ReportSentenceDtoModel({
    required this.taskId,
    required this.hintCount,
    required this.thinkingTime,
  });

  factory ReportSentenceDtoModel.fromJson(Map<String, dynamic> json) =>
      _$ReportSentenceDtoModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReportSentenceDtoModelToJson(this);
}
