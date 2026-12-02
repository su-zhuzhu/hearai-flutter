import 'package:hearai/features/setting/data/models/trophy_type_enum.dart';
import 'package:json_annotation/json_annotation.dart';

part 'trophy_dto.g.dart';

@JsonSerializable()
class TrophyDto {
  final TrophyType trophyType;
  final String name;
  final String desc;
  // 进度，当前值
  final int progress;
  // 目标值
  final int threshold;
  // 是否是隐藏奖杯，隐藏奖杯不允许显示name、desc、progress、threshold
  final bool isHidden;
  final bool isFinished;
  final DateTime? finishedAt;

  TrophyDto({
    required this.trophyType,
    required this.name,
    required this.desc,
    required this.progress,
    required this.threshold,
    required this.isHidden,
    required this.isFinished,
    this.finishedAt,
  });

  factory TrophyDto.fromJson(Map<String, dynamic> json) =>
      _$TrophyDtoFromJson(json);

  Map<String, dynamic> toJson() => _$TrophyDtoToJson(this);
}
