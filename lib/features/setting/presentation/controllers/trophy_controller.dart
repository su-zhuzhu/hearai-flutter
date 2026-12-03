import 'package:hearai/features/setting/data/models/trophy_count.dart';
import 'package:hearai/features/setting/data/models/trophy_dto.dart';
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

/// 我的全部奖杯列表（奖杯排行页数据源）。
@riverpod
class TrophyListController extends _$TrophyListController {
  late final TrophyRepository _repo = ref.read(trophyRepositoryProvider);

  @override
  Future<List<TrophyDto>> build() async {
    return _fetchSorted();
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(_fetchSorted);
  }

  Future<List<TrophyDto>> _fetchSorted() async {
    final trophies = await _repo.getMyTrophies();
    // sort 升序，无视奖杯类型
    trophies.sort((a, b) => a.sort.compareTo(b.sort));
    return trophies;
  }
}
