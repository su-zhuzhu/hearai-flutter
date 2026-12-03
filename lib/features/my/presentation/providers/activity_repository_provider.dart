import 'package:hearai/core/network/dio_provider.dart';
import 'package:hearai/features/my/data/repositories/activity_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'activity_repository_provider.g.dart';

@riverpod
ActivityRepository activityRepository(Ref ref) {
  return ActivityRepositoryImpl(ref.watch(dioProvider));
}
