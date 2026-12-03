// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dict_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dictRepository)
final dictRepositoryProvider = DictRepositoryProvider._();

final class DictRepositoryProvider
    extends $FunctionalProvider<DictRepository, DictRepository, DictRepository>
    with $Provider<DictRepository> {
  DictRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dictRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dictRepositoryHash();

  @$internal
  @override
  $ProviderElement<DictRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DictRepository create(Ref ref) {
    return dictRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DictRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DictRepository>(value),
    );
  }
}

String _$dictRepositoryHash() => r'21b751182ecc68b7f0bc032c328dfbe985373de9';
