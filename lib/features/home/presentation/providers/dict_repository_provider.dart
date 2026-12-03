import 'package:hearai/core/network/dio_provider.dart';
import 'package:hearai/features/home/data/repositories/dict_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dict_repository_provider.g.dart';

@riverpod
DictRepository dictRepository(Ref ref) {
  return DictRepositoryImpl(ref.watch(dioProvider));
}
