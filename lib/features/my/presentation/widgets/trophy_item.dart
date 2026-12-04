import 'package:hearai/core/core.dart';
import 'package:hearai/features/my/data/models/trophy_dto.dart';
import 'package:hearai/features/my/data/models/trophy_type_enum.dart';
import 'package:material_ui/material_ui.dart' hide DateUtils;

/// 单个奖杯展示条目。
///
/// 隐藏奖杯（[TrophyDto.isHidden]）不展示 name/desc/progress/threshold，
/// 统一用占位内容代替。
class TrophyItem extends StatelessWidget {
  const TrophyItem({super.key, required this.trophy});

  final TrophyDto trophy;

  static const String _assetDir = 'assets/images';

  @override
  Widget build(BuildContext context) {
    final type = _TrophyVisual.of(trophy.trophyType);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildBadge(context, type),
          const SizedBox(width: 12),
          Expanded(child: _buildContent(context, type)),
          const SizedBox(width: 8),
          _buildState(context),
        ],
      ),
    );
  }

  // 左侧奖杯图标
  Widget _buildBadge(BuildContext context, _TrophyVisual type) {
    const double size = 44;

    if (trophy.isHidden) {
      return Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainerHighest,
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.help_outline,
          size: 24,
          color: context.colorScheme.onSurfaceVariant,
        ),
      );
    }

    return Opacity(
      // 未完成时压暗，表示尚未点亮
      opacity: trophy.isFinished ? 1 : 0.4,
      child: Image.asset(
        '$_assetDir/${type.assetName}',
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) =>
            Icon(Icons.emoji_events_outlined, size: size, color: type.color),
      ),
    );
  }

  // 中部标题 + 描述 + 进度
  Widget _buildContent(BuildContext context, _TrophyVisual type) {
    final c = context.colorScheme;

    final title = trophy.isHidden ? '隐藏奖杯' : trophy.name;
    final desc = trophy.isHidden ? '达成后揭晓' : trophy.desc;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 6),
            _TypeTag(type: type),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          desc,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.bodySmall?.copyWith(
            color: c.onSurfaceVariant,
          ),
        ),
        if (!trophy.isHidden && !trophy.isFinished) ...[
          const SizedBox(height: 8),
          _buildProgress(context),
        ],
      ],
    );
  }

  // 进度条：当前值/目标值 + 完成率（后端 0-10000，10000 为 100%）
  Widget _buildProgress(BuildContext context) {
    final double rate = (trophy.completionRate / 100).clamp(0, 100);
    final double value = trophy.threshold > 0
        ? (trophy.progress / trophy.threshold).clamp(0.0, 1.0)
        : (rate / 100);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 6,
            backgroundColor: context.colorScheme.surfaceContainerHighest,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${trophy.progress}/${trophy.threshold} · ${_formatRate(rate)}%',
          style: context.textTheme.bodySmall,
        ),
      ],
    );
  }

  static String _formatRate(double rate) => rate == rate.roundToDouble()
      ? rate.toStringAsFixed(0)
      : rate.toStringAsFixed(1);

  // 右侧状态：已完成显示日期，未完成显示百分比占位
  Widget _buildState(BuildContext context) {
    final c = context.colorScheme;

    if (trophy.isFinished) {
      final date = trophy.finishedAt;
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Icon(Icons.check_circle, size: 22, color: c.primary),
          if (date != null) ...[
            const SizedBox(height: 4),
            Text(
              DateUtils.shortDate(date),
              style: context.textTheme.bodySmall?.copyWith(
                color: c.onSurfaceVariant,
              ),
            ),
          ],
        ],
      );
    }

    return Text(
      trophy.isHidden ? '???' : '${_formatRate(trophy.completionRate / 100)}%',
      style: context.textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.w600,
        color: c.onSurfaceVariant,
      ),
    );
  }
}

/// 奖杯等级标签
class _TypeTag extends StatelessWidget {
  const _TypeTag({required this.type});

  final _TrophyVisual type;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: type.color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        type.label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: type.color,
        ),
      ),
    );
  }
}

/// 奖杯等级对应的展示资源
class _TrophyVisual {
  const _TrophyVisual._(this.label, this.assetName, this.color);

  final String label;
  final String assetName;
  final Color color;

  static _TrophyVisual of(TrophyType type) => switch (type) {
    TrophyType.GOLD => const _TrophyVisual._(
      '金牌',
      'trophy_gold.png',
      AppColors.trophyGold,
    ),
    TrophyType.SILVER => const _TrophyVisual._(
      '银牌',
      'trophy_silver.png',
      AppColors.trophySilver,
    ),
    TrophyType.BRONZE => const _TrophyVisual._(
      '铜牌',
      'trophy_bronze.png',
      AppColors.trophyBronze,
    ),
  };
}
