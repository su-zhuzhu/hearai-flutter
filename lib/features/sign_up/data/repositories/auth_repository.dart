import 'package:dio/dio.dart';
import 'package:hearai/features/sign_up/data/models/sign_info.dart';
import 'package:hearai/features/sign_up/data/models/sign_up_google_dto.dart';
import 'package:hearai/features/sign_up/data/models/sign_up_wechat_dto.dart';

abstract interface class AuthRepository {
  Future<SignInfo> signUpWechat(SignUpWechatDto dto);
  Future<SignInfo> signUpGoogle(SignUpGoogleDto dto);
  // 上报设备信息与登录次数计数
  Future<void> signIn(String deviceInfo);
}

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<SignInfo> signUpWechat(SignUpWechatDto dto) async {
    final response = await _dio.post(
      "/auth/sign-up-wechat",
      data: dto.toJson(),
    );
    return SignInfo.fromJson(response.data);
  }

  @override
  Future<SignInfo> signUpGoogle(SignUpGoogleDto dto) async {
    final response = await _dio.post(
      "/auth/sign-up-google",
      data: dto.toJson(),
    );
    return SignInfo.fromJson(response.data);
  }

  @override
  Future<void> signIn(String deviceInfo) async {
    await _dio.post("/auth/sign-in", data: {"deviceInfo": deviceInfo});
  }
}
