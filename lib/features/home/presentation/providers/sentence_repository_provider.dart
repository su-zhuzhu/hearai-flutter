import 'package:hearai/core/network/dio_provider.dart';
import 'package:hearai/features/home/data/repositories/sentence_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sentence_repository_provider.g.dart';

@riverpod
SentenceRepository sentenceRepository(Ref ref) {
  return SentenceRepositoryImpl(ref.watch(dioProvider));
}
