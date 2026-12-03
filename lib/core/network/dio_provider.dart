import 'package:dio/dio.dart';
import 'package:hearai/core/auth/auth_controller_provider.dart';
import 'package:hearai/core/network/api_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  return createApiClient(
    getToken: () => ref.read(authControllerProvider).accessToken,
  );
}
