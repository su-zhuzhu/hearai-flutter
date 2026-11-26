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
    extends $AsyncNotifierProvider<SentenceController, List<SentenceDtoModel>> {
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
    r'aa1cac7a392b57f5e97951860b62caf0713f143f';

abstract class _$SentenceController
    extends $AsyncNotifier<List<SentenceDtoModel>> {
  FutureOr<List<SentenceDtoModel>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<SentenceDtoModel>>, List<SentenceDtoModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<SentenceDtoModel>>,
                List<SentenceDtoModel>
              >,
              AsyncValue<List<SentenceDtoModel>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
