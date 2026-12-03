import 'package:material_ui/material_ui.dart';

/// 金/银/铜奖杯数量展示组件。
///
/// 一行三列布局，每列展示对应奖杯图标和数量。
class TrophyCount extends StatelessWidget {
  const TrophyCount({
    super.key,
    this.goldCount = 0,
    this.silverCount = 0,
    this.bronzeCount = 0,
    this.iconSize = 72,
    this.countStyle,
    this.padding,
  });

  /// 金牌数量
  final int goldCount;

  /// 银牌数量
  final int silverCount;

  /// 铜牌数量
  final int bronzeCount;

  /// 单个奖杯图标尺寸（宽高相同）
  final double iconSize;

  /// 数量文字样式，为空时使用主题默认
  final TextStyle? countStyle;

  /// 整体内边距
  final EdgeInsetsGeometry? padding;

  static const String _assetDir = 'assets/images';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final TextStyle style =
        countStyle ??
        theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold) ??
        const TextStyle(fontWeight: FontWeight.bold);

    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          _TrophyColumn(
            assetName: 'trophy_gold.png',
            assetDir: _assetDir,
            label: '金牌',
            count: goldCount,
            iconSize: iconSize,
            countStyle: style,
          ),
          _TrophyColumn(
            assetName: 'trophy_silver.png',
            assetDir: _assetDir,
            label: '银牌',
            count: silverCount,
            iconSize: iconSize,
            countStyle: style,
          ),
          _TrophyColumn(
            assetName: 'trophy_bronze.png',
            assetDir: _assetDir,
            label: '铜牌',
            count: bronzeCount,
            iconSize: iconSize,
            countStyle: style,
          ),
        ],
      ),
    );
  }
}

/// 单列：奖杯图标 + 数量 + 标签
class _TrophyColumn extends StatelessWidget {
  const _TrophyColumn({
    required this.assetName,
    required this.assetDir,
    required this.label,
    required this.count,
    required this.iconSize,
    required this.countStyle,
  });

  final String assetName;
  final String assetDir;
  final String label;
  final int count;
  final double iconSize;
  final TextStyle countStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Image.asset(
          '$assetDir/$assetName',
          width: iconSize,
          height: iconSize,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) =>
              Icon(Icons.emoji_events_outlined, size: iconSize),
        ),
        const SizedBox(height: 8),
        Text('$count', style: countStyle),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
