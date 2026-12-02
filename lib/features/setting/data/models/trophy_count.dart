import 'package:json_annotation/json_annotation.dart';

part 'trophy_count.g.dart';

@JsonSerializable()
class TrophyCount {
  // ignore: non_constant_identifier_names
  final int GOLD;
  // ignore: non_constant_identifier_names
  final int SILVER;
  // ignore: non_constant_identifier_names
  final int BRONZE;

  TrophyCount({required this.GOLD, required this.SILVER, required this.BRONZE});

  factory TrophyCount.fromJson(Map<String, dynamic> json) =>
      _$TrophyCountFromJson(json);

  Map<String, dynamic> toJson() => _$TrophyCountToJson(this);
}
