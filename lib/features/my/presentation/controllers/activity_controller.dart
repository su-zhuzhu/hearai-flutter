import 'package:hearai/features/my/data/models/activity_dto.dart';
import 'package:hearai/features/my/data/repositories/activity_repository.dart';
import 'package:hearai/features/my/presentation/providers/activity_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'activity_controller.g.dart';

@riverpod
class ActivityController extends _$ActivityController {
  late final ActivityRepository _repo = ref.read(activityRepositoryProvider);

  @override
  Future<List<ActivityDto>> build() async {
    return _repo.getActivities();
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(_repo.getActivities);
  }
}
