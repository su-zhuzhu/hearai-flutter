import 'package:hearai/core/core.dart';
import 'package:hearai/features/home/data/repositories/sentence_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sentence_repository_provider.g.dart';

@riverpod
SentenceRepository sentenceRepository(Ref ref) {
  return sl<SentenceRepository>();
}
