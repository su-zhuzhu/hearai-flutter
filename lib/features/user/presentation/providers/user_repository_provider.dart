import 'package:hearai/core/network/dio_provider.dart';
import 'package:hearai/features/user/data/repositories/user_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_repository_provider.g.dart';

@riverpod
UserRepository userRepository(Ref ref) {
  return UserRepositoryImpl(ref.watch(dioProvider));
}
