import 'package:go_router/go_router.dart';
import 'package:hearai/core/auth/auth_controller_provider.dart';
import 'package:hearai/features/home/presentation/pages/home_page.dart';
import 'package:hearai/features/my/presentation/pages/my_page.dart';
import 'package:hearai/features/my/presentation/pages/activity_page.dart';
import 'package:hearai/features/setting/presentation/pages/setting_page.dart';
import 'package:hearai/features/my/presentation/pages/trophy_page.dart';
import 'package:hearai/features/sign_up/presentation/pages/init_settings_page.dart';
import 'package:hearai/features/sign_up/presentation/pages/sign_up_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'route_guards.dart';
import 'route_paths.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    redirect: (context, state) => routeGuard(ref, context, state),
    refreshListenable: ref.watch(authControllerProvider),
    initialLocation: RoutePaths.signUp,
    routes: [
      GoRoute(
        path: RoutePaths.home,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: RoutePaths.signUp,
        name: 'signUp',
        builder: (context, state) => const SignUpPage(),
      ),
      GoRoute(
        path: RoutePaths.initSettings,
        name: 'initSettings',
        builder: (context, state) => const InitSettingsPage(),
      ),
      GoRoute(
        path: RoutePaths.setting,
        name: 'setting',
        builder: (context, state) => const SettingPage(),
      ),
      GoRoute(
        path: RoutePaths.trophy,
        name: 'trophy',
        builder: (context, state) => const TrophyPage(),
      ),
      GoRoute(
        path: RoutePaths.activity,
        name: 'activity',
        builder: (context, state) => const ActivityPage(),
      ),
      GoRoute(
        path: RoutePaths.my,
        name: 'my',
        builder: (context, state) => const MyPage(),
      ),
    ],
  );

  ref.onDispose(router.dispose);

  return router;
}
