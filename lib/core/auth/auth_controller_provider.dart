import 'package:hearai/core/auth/auth_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_controller_provider.g.dart';

@Riverpod(keepAlive: true)
AuthController authController(Ref ref) {
  final controller = AuthController();
  ref.onDispose(controller.dispose);
  return controller;
}
