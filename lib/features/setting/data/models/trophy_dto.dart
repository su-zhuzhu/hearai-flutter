import 'package:hearai/features/setting/data/models/trophy_type_enum.dart';
import 'package:json_annotation/json_annotation.dart';

part 'trophy_dto.g.dart';

@JsonSerializable()
class TrophyDto {
  final TrophyType trophyType;
  // 如果 isHidden=true，则后端可能会返回 "-" 或其他用来隐藏数据
  final String name;
  // 如果 isHidden=true，则后端可能会返回 "-" 或其他用来隐藏数据
  final String desc;
  // 进度，当前值 如果 isHidden=true，则后端可能会返回 0 或其他用来隐藏数据
  final int progress;
  // 目标值 如果 isHidden=true，则后端可能会返回 0 或其他用来隐藏数据
  final int threshold;
  // 是否是隐藏奖杯，隐藏奖杯不允许显示name、desc、progress、threshold
  final bool isHidden;
  final bool isFinished;
  final DateTime? finishedAt;
  // 排序 升序 无视奖杯类型
  final int sort;
  // 奖杯完成率 0-10000 10000为100%
  final int completionRate;

  TrophyDto({
    required this.trophyType,
    required this.name,
    required this.desc,
    required this.progress,
    required this.threshold,
    required this.isHidden,
    required this.isFinished,
    this.finishedAt,
    required this.sort,
    required this.completionRate,
  });

  factory TrophyDto.fromJson(Map<String, dynamic> json) =>
      _$TrophyDtoFromJson(json);

  Map<String, dynamic> toJson() => _$TrophyDtoToJson(this);
}
