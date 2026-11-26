import 'package:flutter/material.dart';
import 'package:hearai/core/core.dart';
import 'package:hearai/features/setting/setting.dart';
import 'package:hearai/shared/shared.dart';
import 'package:go_router/go_router.dart';

// 注册 - 初始设置
class InitSettingsPage extends StatefulWidget {
  const InitSettingsPage({super.key});

  @override
  State<InitSettingsPage> createState() => _InitSettingsPageState();
}

class _InitSettingsPageState extends State<InitSettingsPage> {
  final authController = sl<AuthController>();
  final userRepository = sl<UserRepository>();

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
                        DropdownMenuItem(value: 1, child: Text('单词宝宝')),
                        DropdownMenuItem(value: 2, child: Text('萌新蛋子')),
                        DropdownMenuItem(value: 3, child: Text('半熟菜鸟')),
                        DropdownMenuItem(value: 4, child: Text('老油条')),
                        DropdownMenuItem(value: 5, child: Text('Wordmon 大师')),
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
                    await userRepository.updateProfile(
                      UpdateUserDtoModel(sentenceLevel: _selectedLevel),
                    );
                    authController.completeOnboarding();
                    if (!context.mounted) return;
                    context.go(RoutePaths.home);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.orange,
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
