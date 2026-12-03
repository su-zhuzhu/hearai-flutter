import 'package:go_router/go_router.dart';
import 'package:hearai/core/auth/auth_controller_provider.dart';
import 'package:hearai/core/router/route_paths.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

Future<String?> routeGuard(
  Ref ref,
  BuildContext context,
  GoRouterState state,
) async {
  final auth = ref.read(authControllerProvider);

  if (auth.isLoading) return null;

  final location = state.uri.toString();
  final isOnSignUp = location == RoutePaths.signUp;
  final isOnInitSettings = location == RoutePaths.initSettings;

  // --- Not authenticated ------------------------------------------------
  if (!auth.isAuthenticated) {
    if (!isOnSignUp) return RoutePaths.signUp;
    return null;
  }

  // --- Authenticated but not yet onboarded ------------------------------
  if (auth.isNewUser) {
    if (!isOnInitSettings) return RoutePaths.initSettings;
    return null;
  }

  // --- Fully authenticated — keep public pages out ----------------------
  if (isOnSignUp || isOnInitSettings) return RoutePaths.home;

  return null;
}
