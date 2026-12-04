import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:hearai/core/core.dart';
import 'package:hearai/features/my/data/models/activity_dto.dart';
import 'package:material_ui/material_ui.dart';

/// 活动卡片：封面做模糊背景，中间居中展示活动名 + 描述 + 收集数，
/// 左上角限时日期、右上角斜置的 LIMITED 角标。
class ActivityCard extends StatelessWidget {
  const ActivityCard({
    super.key,
    required this.activity,
    this.onTap,
    this.borderRadius = 20,
    // 与轮播（高 200 / 单页宽 ~305）保持一致的横幅比例
    this.aspectRatio = 1.5,
    this.height,
  });

  final ActivityDto activity;
  final VoidCallback? onTap;

  /// 圆角半径
  final double borderRadius;

  /// 宽高比（宽/高），[height] 为空时生效
  final double aspectRatio;

  /// 固定高度（轮播用），为空时按 [aspectRatio] 自适应
  final double? height;

  @override
  Widget build(BuildContext context) {
    final card = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: _buildCard(context),
    );

    if (height != null) return SizedBox(height: height, child: card);
    return AspectRatio(aspectRatio: aspectRatio, child: card);
  }

  Widget _buildCard(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 封面已做模糊 + 降透明度，这里再统一压暗一层（代替原来的渐变），
            // 保证白字清晰
            _buildCover(),
            const ColoredBox(color: AppColors.imageOverlay),
            _buildDateTag(context),
            _buildLimitedRibbon(context),
            _buildBody(context),
          ],
        ),
      ),
    );
  }

  /// 模糊 + 降透明度的封面，弱化背景存在感
  Widget _buildCover() {
    return ImageFiltered(
      imageFilter: ui.ImageFilter.blur(sigmaX: 4, sigmaY: 4),
      child: Opacity(
        opacity: 0.9,
        child: Transform.scale(
          scale: 1.08,
          // CachedNetworkImage 以 URL 为 cacheKey：首次成功下载后写入本地
          // 磁盘缓存，之后同一个 cover 直接走本地文件，跨重启也有效。
          child: CachedNetworkImage(
            imageUrl: activity.cover,
            fit: BoxFit.cover,
            memCacheWidth: 900,
            fadeInDuration: Duration.zero,
            fadeOutDuration: Duration.zero,
            placeholder: (context, url) => const Center(
              child: SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
            errorWidget: (context, url, error) =>
                const Center(child: Icon(Icons.image_outlined, size: 36)),
          ),
        ),
      ),
    );
  }

  /// 中间居中的主内容：活动名 + 描述 + 收集数
  Widget _buildBody(BuildContext context) {
    final white = AppColors.onImage;

    return Positioned.fill(
      child: Padding(
        // 左右留出内边距，上下避开角标区域
        padding: const EdgeInsets.fromLTRB(18, 40, 18, 18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              activity.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: white,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              activity.desc,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.4,
                color: white.withValues(alpha: 0.9),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '收集数: ${activity.learntCount} / ${activity.sentenceCount}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: white.withValues(alpha: 0.95),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 左上角：限时日期
  Widget _buildDateTag(BuildContext context) {
    final color = AppColors.onImage.withValues(alpha: 0.92);

    return Positioned(
      top: 12,
      left: 14,
      right: 70, // 给右上角标留出位置
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.schedule, size: 14, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              _dateRangeText(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 右上角斜置的 LIMITED 缎带
  Widget _buildLimitedRibbon(BuildContext context) {
    // 缎带按中心旋转 45°，两端超出卡片由外层 ClipRRect 裁掉，
    // 露出的正好是压住右上角的斜条
    return Positioned(
      top: 18,
      right: -30,
      child: Transform.rotate(
        angle: math.pi / 4,
        child: Container(
          width: 130,
          padding: const EdgeInsets.symmetric(vertical: 4),
          color: AppColors.activityBadge,
          alignment: Alignment.center,
          child: const Text(
            'LIMITED',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
              color: AppColors.onImage,
            ),
          ),
        ),
      ),
    );
  }

  /// 起止日期组织成一段可读文案，缺哪端就只说另一端
  String _dateRangeText() {
    final start = activity.startDate;
    final end = activity.endDate;

    if (start == null && end == null) return '长期有效';
    if (start == null) return '截止 ${_formatDate(end!)}';
    if (end == null) return '${_formatDate(start)} 起';
    return '${_formatDate(start)} - ${_formatDate(end)}';
  }

  static String _formatDate(DateTime date) =>
      '${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}';
}
