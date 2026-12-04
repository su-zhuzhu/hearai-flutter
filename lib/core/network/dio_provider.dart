import 'dart:async';

import 'package:dio/dio.dart';
import 'package:hearai/core/auth/auth_controller_provider.dart';
import 'package:hearai/core/network/api_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final auth = ref.read(authControllerProvider);
  return createApiClient(
    getToken: () => auth.accessToken,
    // 401 说明本地存的 token 已失效：清掉登录态，routeGuard 会
    // 通过 refreshListenable 自动把用户送回登录页。
    onUnauthorized: () => unawaited(auth.clearAuth()),
  );
}
