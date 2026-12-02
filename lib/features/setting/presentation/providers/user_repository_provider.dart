import 'package:hearai/core/core.dart';
import 'package:hearai/features/setting/data/repositories/user_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_repository_provider.g.dart';

@riverpod
UserRepository userRepository(Ref ref) {
  return sl<UserRepository>();
}
