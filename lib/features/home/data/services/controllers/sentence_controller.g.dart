// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentence_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SentenceController)
final sentenceControllerProvider = SentenceControllerProvider._();

final class SentenceControllerProvider
    extends $AsyncNotifierProvider<SentenceController, List<SentenceDto>> {
  SentenceControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sentenceControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sentenceControllerHash();

  @$internal
  @override
  SentenceController create() => SentenceController();
}

String _$sentenceControllerHash() =>
    r'86cc052dd30cc4678de1f3b7f12f260e96aad68a';

abstract class _$SentenceController extends $AsyncNotifier<List<SentenceDto>> {
  FutureOr<List<SentenceDto>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<SentenceDto>>, List<SentenceDto>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<SentenceDto>>, List<SentenceDto>>,
              AsyncValue<List<SentenceDto>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
