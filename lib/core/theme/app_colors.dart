import 'package:material_ui/material_ui.dart';

/// 应用颜色常量（design tokens）。
///
/// 约定：
/// - 主题角色色（primary / surface / onSurface 等）由 [AppTheme] 基于
///   [seed] 生成，业务组件优先从 `Theme.of(context).colorScheme` 取色；
/// - 这个文件只放 ColorScheme 覆盖不到的固定色，避免在 widget 里散落魔法值；
/// - 这里只做集中管理，颜色值保持现状，调整色板属于设计变更，需要单独确认。
abstract final class AppColors {
  AppColors._();

  // --- Theme -------------------------------------------------
  /// 主题种子色。Material 3 会据此生成整套色调。
  static const Color seed = Color(0xFFFFFFFF);

  // --- Semantic ----------------------------------------------
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  // --- Content -----------------------------------------------
  /// 首页单词正文（当前固定黑色）
  static const Color word = Color(0xFF000000);

  /// 未揭示的单词：与背景几乎不可区分
  static const Color wordHidden = Color(0x01000000);

  /// 单词下划线
  static const Color wordUnderline = Color(0x60000000);

  // --- Fixed surfaces ----------------------------------------
  /// 词典弹层的固定白底
  static const Color sheet = Color(0xFFFFFFFF);

  /// 白色弹层上的文字 / 图标
  static const Color onSheet = Color(0xDD000000);

  // --- Overlays ----------------------------------------------
  /// 弹窗遮罩（Colors.black54）
  static const Color scrim = Color(0x8A000000);

  /// 图片上方的压暗遮罩（32% 黑）
  static const Color imageOverlay = Color(0x52000000);

  /// 图片上的文字 / 图标
  static const Color onImage = Color(0xFFFFFFFF);

  // --- Accents -----------------------------------------------
  /// 活动「LIMITED」角标
  static const Color activityBadge = Color(0xFFFF5252);

  /// 首次配置页 CTA 按钮（Colors.orange）
  static const Color ctaOrange = Color(0xFFFF9800);

  // --- Trophy ------------------------------------------------
  static const Color trophyGold = Color(0xFFFFB300);
  static const Color trophySilver = Color(0xFF90A4AE);
  static const Color trophyBronze = Color(0xFFBF7B4B);
}
