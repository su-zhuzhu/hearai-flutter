import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static TextTheme _baseTextTheme(Brightness brightness) {
    final base = ThemeData(brightness: brightness).textTheme;
    return base.apply(
      fontFamily: 'NotoSansSC',
      fontFamilyFallback: const ['NotoSerifSC', 'Lora'],
    );
  }

  static ThemeData get lightTheme {
    final scheme = _scheme(Brightness.light);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      // 和 colorScheme.surface 同值，避免两处各算一次 fromSeed
      scaffoldBackgroundColor: scheme.surface,
      textTheme: _baseTextTheme(Brightness.light),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: NoAnimationPageTransitionsBuilder(),
          TargetPlatform.iOS: NoAnimationPageTransitionsBuilder(),
          TargetPlatform.windows: NoAnimationPageTransitionsBuilder(),
        },
      ),
    );
  }

  static ThemeData get darkTheme {
    final scheme = _scheme(Brightness.dark);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: _baseTextTheme(Brightness.dark),
    );
  }

  /// 两个主题共用同一个种子色，只切换亮度。
  static ColorScheme _scheme(Brightness brightness) {
    return ColorScheme.fromSeed(
      seedColor: AppColors.seed,
      brightness: brightness,
    );
  }
}

class NoAnimationPageTransitionsBuilder extends PageTransitionsBuilder {
  final bool allowSnapshotting;
  final bool allowEnterRouteSnapshotting;
  final Color? backgroundColor;

  const NoAnimationPageTransitionsBuilder({
    this.allowSnapshotting = true,
    this.allowEnterRouteSnapshotting = true,
    this.backgroundColor,
  });

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    // 👇 直接返回 child，不加任何动画
    return child;
  }
}
