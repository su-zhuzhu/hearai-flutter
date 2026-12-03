import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hearai/core/auth/auth_controller_provider.dart';
import 'package:hearai/features/sign_up/data/services/device_info_service.dart';
import 'package:hearai/features/sign_up/presentation/providers/auth_repository_provider.dart';

Future<ProviderContainer> createContainer() async {
  final container = ProviderContainer();

  final auth = container.read(authControllerProvider);
  await auth.init();

  // 没有 token 时不发，AuthInterceptor 不会加 Authorization 头
  if (auth.isAuthenticated) {
    unawaited(_reportSignIn(container));
  }

  return container;
}

/// 启动上报不能拖慢或打断启动，失败只打日志
Future<void> _reportSignIn(ProviderContainer container) async {
  try {
    final deviceInfo = await DeviceInfoService().deviceInfo();
    await container.read(authRepositoryProvider).signIn(deviceInfo);
  } catch (e, stackTrace) {
    debugPrint('sign-in report failed: $e');
    debugPrintStack(stackTrace: stackTrace);
  }
}
