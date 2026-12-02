import 'package:hearai/features/setting/data/models/update_user_dto.dart';
import 'package:hearai/features/setting/data/models/user_dto.dart';
import 'package:hearai/features/setting/data/repositories/user_repository.dart';
import 'package:hearai/features/setting/presentation/providers/user_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_controller.g.dart';

@riverpod
class UserController extends _$UserController {
  late final UserRepository _repo = ref.read(userRepositoryProvider);

  @override
  Future<UserDto> build() async {
    return _repo.getProfile();
  }

  Future<void> refreshProfile() async {
    state = await AsyncValue.guard(() => _repo.getProfile());
  }

  Future<void> updateProfile(UpdateUserDto body) async {
    state = await AsyncValue.guard(() => _repo.updateProfile(body));
  }
}
