import 'package:hearai/features/setting/data/models/trophy_count.dart';
import 'package:hearai/features/setting/data/repositories/trophy_repository.dart';
import 'package:hearai/features/setting/presentation/providers/trophy_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'trophy_controller.g.dart';

@riverpod
class TrophyController extends _$TrophyController {
  late final TrophyRepository _repo = ref.read(trophyRepositoryProvider);

  @override
  Future<TrophyCount> build() async {
    return _repo.getMyTrophyCount();
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(() => _repo.getMyTrophyCount());
  }
}
