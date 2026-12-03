import 'package:hearai/core/core.dart';
import 'package:hearai/features/setting/data/repositories/trophy_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'trophy_repository_provider.g.dart';

@riverpod
TrophyRepository trophyRepository(Ref ref) {
  return sl<TrophyRepository>();
}
