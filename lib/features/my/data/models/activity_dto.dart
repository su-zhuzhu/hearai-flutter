import 'package:json_annotation/json_annotation.dart';

part 'activity_dto.g.dart';

@JsonSerializable()
class ActivityDto {
  final String name;
  final String desc;
  // 封面图地址
  final String cover;
  // 开始时间，未设置时为 null
  final DateTime? startDate;
  // 结束时间，未设置时为 null
  final DateTime? endDate;
  // 活动总句数
  final int sentenceCount;
  // 已学句数
  final int learntCount;

  ActivityDto({
    required this.name,
    required this.desc,
    required this.cover,
    this.startDate,
    this.endDate,
    required this.sentenceCount,
    required this.learntCount,
  });

  factory ActivityDto.fromJson(Map<String, dynamic> json) =>
      _$ActivityDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ActivityDtoToJson(this);
}
