import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hearai/core/core.dart';
import 'package:hearai/features/my/presentation/controllers/activity_controller.dart';
import 'package:hearai/features/my/presentation/widgets/activity_card.dart';
import 'package:material_ui/material_ui.dart';

/// 活动列表页：竖向列表复用 [ActivityCard]，不做轮播。
class ActivityPage extends ConsumerWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activitiesAsync = ref.watch(activityControllerProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(context),
            Expanded(
              child: activitiesAsync.when(
                skipLoadingOnRefresh: false,
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, stackTrace) {
                  debugPrintStack(stackTrace: stackTrace);
                  return _ErrorView(message: '$e');
                },
                data: (activities) => activities.isEmpty
                    ? const _EmptyView()
                    : RefreshIndicator(
                        onRefresh: () => ref
                            .read(activityControllerProvider.notifier)
                            .refresh(),
                        child: ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          itemCount: activities.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 14),
                          itemBuilder: (context, index) {
                            final activity = activities[index];
                            return ActivityCard(
                              key: ValueKey(
                                '${activity.name}-${activity.startDate}',
                              ),
                              activity: activity,
                              // 活动详情页待接入，先只做触感反馈
                              onTap: () => HapticsManager.light(),
                            );
                          },
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 顶部：返回
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          // 返回
          IconButton(
            iconSize: 24,
            icon: Icon(Icons.arrow_back),
            onPressed: () async {
              HapticsManager.light();
              context.pop();
            },
          ),
          Text(
            '限时活动',
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.local_activity_outlined,
            size: 48,
            color: context.colorScheme.outline,
          ),
          const SizedBox(height: 12),
          Text('暂无活动', style: context.textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _ErrorView extends ConsumerWidget {
  const _ErrorView({required this.message});

  final String message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message, style: context.textTheme.bodyMedium),
            const SizedBox(height: 12),
            FilledButton.tonal(
              onPressed: () {
                HapticsManager.light();
                ref.invalidate(activityControllerProvider);
              },
              child: const Text('重试'),
            ),
          ],
        ),
      ),
    );
  }
}
