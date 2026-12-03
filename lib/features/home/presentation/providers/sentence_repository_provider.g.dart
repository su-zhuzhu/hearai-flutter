// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentence_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sentenceRepository)
final sentenceRepositoryProvider = SentenceRepositoryProvider._();

final class SentenceRepositoryProvider
    extends
        $FunctionalProvider<
          SentenceRepository,
          SentenceRepository,
          SentenceRepository
        >
    with $Provider<SentenceRepository> {
  SentenceRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sentenceRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sentenceRepositoryHash();

  @$internal
  @override
  $ProviderElement<SentenceRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SentenceRepository create(Ref ref) {
    return sentenceRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SentenceRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SentenceRepository>(value),
    );
  }
}

String _$sentenceRepositoryHash() =>
    r'9f8198f097a5cc96d108ea18f0a6986329473e46';
