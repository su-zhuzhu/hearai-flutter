import 'package:hearai/core/network/dio_provider.dart';
import 'package:hearai/features/my/data/repositories/trophy_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'trophy_repository_provider.g.dart';

@riverpod
TrophyRepository trophyRepository(Ref ref) {
  return TrophyRepositoryImpl(ref.watch(dioProvider));
}
