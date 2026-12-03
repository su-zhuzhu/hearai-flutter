import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hearai/core/core.dart';
import 'package:hearai/features/user/data/models/user_dto.dart';
import 'package:hearai/features/my/presentation/controllers/activity_controller.dart';
import 'package:hearai/features/my/presentation/controllers/trophy_controller.dart';
import 'package:hearai/features/user/presentation/controllers/user_controller.dart';
import 'package:hearai/features/my/presentation/widgets/activity_carousel.dart';
import 'package:hearai/features/my/presentation/widgets/trophy_count.dart';
import 'package:material_ui/material_ui.dart';

class MyPage extends ConsumerStatefulWidget {
  const MyPage({super.key});

  @override
  ConsumerState<MyPage> createState() => _MyPageState();
}

class _MyPageState extends ConsumerState<MyPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(userControllerProvider);
    final trophyAsync = ref.watch(trophyControllerProvider);

    return Scaffold(
      body: userAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, stackTrace) {
          debugPrintStack(stackTrace: stackTrace);
          return Center(child: Text('Error: $e'));
        },
        data: (user) {
          return ListView(
            children: [
              _buildHeader(context, user),
              const SizedBox(height: 16),

              // 奖杯排行
              trophyAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (e, stackTrace) {
                  debugPrintStack(stackTrace: stackTrace);
                  return const SizedBox.shrink();
                },
                data: (trophy) => InkWell(
                  onTap: () async {
                    HapticsManager.light();
                    await context.push(RoutePaths.trophy);
                  },
                  child: Column(
                    children: [
                      TrophyCount(
                        goldCount: trophy.GOLD,
                        silverCount: trophy.SILVER,
                        bronzeCount: trophy.BRONZE,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // 限时活动轮播
              ref
                  .watch(activityControllerProvider)
                  .when(
                    loading: () => const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (e, stackTrace) {
                      debugPrintStack(stackTrace: stackTrace);
                      return const SizedBox.shrink();
                    },
                    data: (activities) => activities.isEmpty
                        ? const SizedBox.shrink()
                        : Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: ActivityCarousel(
                              activities: activities,
                              onTap: () async {
                                HapticsManager.light();
                                await context.push(RoutePaths.activity);
                                // 返回后刷新：活动进度可能变化
                                ref.invalidate(activityControllerProvider);
                              },
                            ),
                          ),
                  ),

              const SizedBox(height: 42),
              _buildCopyright(context),
              const SizedBox(height: 52),
            ],
          );
        },
      ),
    );
  }

  // Header 区域
  Widget _buildHeader(BuildContext context, UserDto user) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // 左列
              Column(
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
                ],
              ),
              // 右列
              Row(
                children: [
                  // 分享
                  IconButton(
                    iconSize: 24,
                    icon: Icon(Icons.settings),
                    onPressed: () async {
                      HapticsManager.light();
                    },
                  ),
                  // 分享
                  IconButton(
                    iconSize: 24,
                    icon: Icon(Icons.share),
                    onPressed: () async {
                      HapticsManager.light();
                    },
                  ),
                ],
              ),
            ],
          ),
          Icon(Icons.account_circle, size: 72),
          const SizedBox(height: 12),
          Text(user.nickname, style: context.textTheme.titleLarge),
        ],
      ),
    );
  }

  // 版权
  Widget _buildCopyright(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text("version 3.0"),

          const SizedBox(height: 4),
          Text("© 2026 ZHUZHU Studio"),
        ],
      ),
    );
  }
}
