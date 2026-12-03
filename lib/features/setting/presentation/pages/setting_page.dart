import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hearai/core/core.dart';
import 'package:hearai/features/setting/data/models/update_user_dto.dart';
import 'package:hearai/features/setting/data/models/user_dto.dart';
import 'package:hearai/features/setting/presentation/controllers/trophy_controller.dart';
import 'package:hearai/features/setting/presentation/controllers/user_controller.dart';
import 'package:hearai/features/setting/presentation/widgets/trophy_count.dart';
import 'package:hearai/shared/shared.dart';
import 'package:material_ui/material_ui.dart';

class SettingPage extends ConsumerStatefulWidget {
  const SettingPage({super.key});

  @override
  ConsumerState<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends ConsumerState<SettingPage> {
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

              // 学习设置
              SectionTitle(
                title: '学习设置',
                children: [
                  DropdownSelectionTile<int>(
                    title: '词汇量等级',
                    value: user.sentenceLevel,
                    items: [
                      DropdownMenuItem(value: 0, child: Text('初学者')),
                      DropdownMenuItem(value: 1, child: Text('初级')),
                      DropdownMenuItem(value: 2, child: Text('中级')),
                      DropdownMenuItem(value: 3, child: Text('中高级')),
                      DropdownMenuItem(value: 4, child: Text('高级')),
                      DropdownMenuItem(value: 5, child: Text('精通')),
                    ],
                    onChanged: (value) async {
                      HapticsManager.light();
                      if (value == null || value == user.sentenceLevel) return;
                      await ref
                          .read(userControllerProvider.notifier)
                          .updateProfile(UpdateUserDto(sentenceLevel: value));
                      if (!context.mounted) return;
                      showClassicNotify(
                        context: context,
                        title: '已经生效',
                        dialogType: DialogType.success,
                      );
                    },
                  ),
                  ClickableTile(
                    title: '隐私政策',
                    subtitle: '点击查看隐私政策',
                    icon: Icons.privacy_tip,
                    onTap: () {
                      HapticsManager.light();
                    },
                  ),
                ],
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
              // 返回
              IconButton(
                iconSize: 24,
                icon: Icon(Icons.arrow_back),
                onPressed: () async {
                  HapticsManager.light();
                  context.pop();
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
          Text("© 2026 zhuzhu"),
          const SizedBox(height: 4),
          Text("version 2.0"),
        ],
      ),
    );
  }
}
