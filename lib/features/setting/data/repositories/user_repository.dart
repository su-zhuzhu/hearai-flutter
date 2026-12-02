import 'package:dio/dio.dart';
import 'package:hearai/features/setting/data/models/update_user_dto.dart';
import 'package:hearai/features/setting/data/models/user_dto.dart';

abstract interface class UserRepository {
  Future<UserDto> getProfile();
  Future<UserDto> updateProfile(UpdateUserDto body);
}

class UserRepositoryImpl implements UserRepository {
  const UserRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<UserDto> getProfile() async {
    final response = await _dio.get("/users/me");
    return UserDto.fromJson(response.data);
  }

  @override
  Future<UserDto> updateProfile(UpdateUserDto body) async {
    final response = await _dio.patch("/users/me", data: body.toJson());
    return UserDto.fromJson(response.data);
  }
}
