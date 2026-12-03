import 'dart:async';

import 'package:hearai/features/my/data/models/activity_dto.dart';
import 'package:hearai/features/my/presentation/widgets/activity_card.dart';
import 'package:material_ui/material_ui.dart';

/// 活动轮播：横向滑动 + 自动播放 + 圆点指示器。
class ActivityCarousel extends StatefulWidget {
  const ActivityCarousel({
    super.key,
    required this.activities,
    this.onTap,
    this.height = 200,
    this.viewportFraction = 0.88,
    this.interval = const Duration(seconds: 4),
  });

  final List<ActivityDto> activities;

  /// 点击卡片
  final VoidCallback? onTap;

  final double height;

  /// 两侧露出一小截，营造轮播感
  final double viewportFraction;

  /// 自动播放间隔，null 表示不自动播
  final Duration? interval;

  @override
  State<ActivityCarousel> createState() => _ActivityCarouselState();
}

class _ActivityCarouselState extends State<ActivityCarousel> {
  late final PageController _controller = PageController(
    viewportFraction: widget.viewportFraction,
  );
  Timer? _timer;
  int _index = 0;

  bool get _canAutoPlay =>
      widget.interval != null && widget.activities.length > 1;

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    if (!_canAutoPlay) return;
    _timer?.cancel();
    _timer = Timer.periodic(widget.interval!, (_) {
      if (!mounted || !_controller.hasClients) return;
      final next = (_index + 1) % widget.activities.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
      );
    });
  }

  void _stopAutoPlay() => _timer?.cancel();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: widget.height,
          // 用户拖动/缩放期间暂停自动播，松手后重新计时
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification is ScrollStartNotification) {
                _stopAutoPlay();
              } else if (notification is ScrollEndNotification) {
                _startAutoPlay();
              }
              return false;
            },
            child: PageView.builder(
              controller: _controller,
              itemCount: widget.activities.length,
              onPageChanged: (index) => setState(() => _index = index),
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: ActivityCard(
                  activity: widget.activities[index],
                  height: widget.height,
                  onTap: widget.onTap,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        _Dots(count: widget.activities.length, active: _index),
      ],
    );
  }
}

/// 圆点指示器
class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.active});

  final int count;
  final int active;

  @override
  Widget build(BuildContext context) {
    if (count <= 1) return const SizedBox.shrink();

    final c = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == active ? 16 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: i == active ? c.primary : c.outlineVariant,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
      ],
    );
  }
}
