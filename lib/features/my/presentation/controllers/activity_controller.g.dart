// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ActivityController)
final activityControllerProvider = ActivityControllerProvider._();

final class ActivityControllerProvider
    extends $AsyncNotifierProvider<ActivityController, List<ActivityDto>> {
  ActivityControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activityControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activityControllerHash();

  @$internal
  @override
  ActivityController create() => ActivityController();
}

String _$activityControllerHash() =>
    r'8cea87f1e0c0baa4678c40f77775a2b5b099e1d9';

abstract class _$ActivityController extends $AsyncNotifier<List<ActivityDto>> {
  FutureOr<List<ActivityDto>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<ActivityDto>>, List<ActivityDto>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ActivityDto>>, List<ActivityDto>>,
              AsyncValue<List<ActivityDto>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
