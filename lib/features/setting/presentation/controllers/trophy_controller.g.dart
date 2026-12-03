// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trophy_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TrophyController)
final trophyControllerProvider = TrophyControllerProvider._();

final class TrophyControllerProvider
    extends $AsyncNotifierProvider<TrophyController, TrophyCount> {
  TrophyControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trophyControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trophyControllerHash();

  @$internal
  @override
  TrophyController create() => TrophyController();
}

String _$trophyControllerHash() => r'9b0540a83e415e1d3a6f7f86f9d8d852cf49e0c2';

abstract class _$TrophyController extends $AsyncNotifier<TrophyCount> {
  FutureOr<TrophyCount> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<TrophyCount>, TrophyCount>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TrophyCount>, TrophyCount>,
              AsyncValue<TrophyCount>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 我的全部奖杯列表（奖杯排行页数据源）。

@ProviderFor(TrophyListController)
final trophyListControllerProvider = TrophyListControllerProvider._();

/// 我的全部奖杯列表（奖杯排行页数据源）。
final class TrophyListControllerProvider
    extends $AsyncNotifierProvider<TrophyListController, List<TrophyDto>> {
  /// 我的全部奖杯列表（奖杯排行页数据源）。
  TrophyListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trophyListControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trophyListControllerHash();

  @$internal
  @override
  TrophyListController create() => TrophyListController();
}

String _$trophyListControllerHash() =>
    r'bfc722a97d584309bfa7940a6285a0c709535a2e';

/// 我的全部奖杯列表（奖杯排行页数据源）。

abstract class _$TrophyListController extends $AsyncNotifier<List<TrophyDto>> {
  FutureOr<List<TrophyDto>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<TrophyDto>>, List<TrophyDto>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<TrophyDto>>, List<TrophyDto>>,
              AsyncValue<List<TrophyDto>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
