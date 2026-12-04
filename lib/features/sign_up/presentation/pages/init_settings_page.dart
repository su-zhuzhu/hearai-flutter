import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hearai/core/core.dart';
import 'package:hearai/features/user/data/models/update_user_dto.dart';
import 'package:hearai/features/user/presentation/controllers/user_controller.dart';
import 'package:hearai/shared/shared.dart';
import 'package:material_ui/material_ui.dart';

// 注册 - 初始设置
class InitSettingsPage extends ConsumerStatefulWidget {
  const InitSettingsPage({super.key});

  @override
  ConsumerState<InitSettingsPage> createState() => _InitSettingsPageState();
}

class _InitSettingsPageState extends ConsumerState<InitSettingsPage> {
  // 用户选择的词汇量等级
  int _selectedLevel = 1;

  @override
  void initState() {
    super.initState();
  }

  // --- Build ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SectionTitle(
                  title: '首次配置',
                  children: [
                    DropdownSelectionTile<int>(
                      title: '词汇量等级',
                      value: _selectedLevel,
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
                        if (value == null) return;
                        setState(() {
                          _selectedLevel = value;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.xl),
                FilledButton.icon(
                  onPressed: () async {
                    HapticsManager.light();
                    await ref
                        .read(userControllerProvider.notifier)
                        .updateProfile(
                          UpdateUserDto(sentenceLevel: _selectedLevel),
                        );
                    if (!context.mounted) return;
                    ref.read(authControllerProvider).completeOnboarding();
                    context.go(RoutePaths.home);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.ctaOrange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppDimensions.borderRadius,
                      ),
                    ),
                  ),
                  icon: const Icon(
                    Icons.menu_book,
                    color: Colors.white,
                    size: 24,
                  ),
                  iconAlignment: IconAlignment.start,
                  label: Text(
                    ' 让我们开始学习！ ',
                    style: AppTextStyles.labelLarge(
                      context,
                    ).copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
