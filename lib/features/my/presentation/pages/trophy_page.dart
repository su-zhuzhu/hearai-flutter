import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hearai/core/core.dart';
import 'package:hearai/features/my/data/models/trophy_dto.dart';
import 'package:hearai/features/my/presentation/controllers/trophy_controller.dart';
import 'package:hearai/features/my/presentation/widgets/trophy_item.dart';
import 'package:material_ui/material_ui.dart';

/// 奖杯页：展示我的全部奖杯。
///
/// 数据来自 [trophyListControllerProvider]（按 sort 升序），
/// TAB 分为「未完成 / 已完成 / 全部」。
class TrophyPage extends ConsumerStatefulWidget {
  const TrophyPage({super.key});

  @override
  ConsumerState<TrophyPage> createState() => _TrophyPageState();
}

class _TrophyPageState extends ConsumerState<TrophyPage> {
  @override
  Widget build(BuildContext context) {
    final trophiesAsync = ref.watch(trophyListControllerProvider);

    return Scaffold(
      body: SafeArea(
        child: trophiesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, stackTrace) {
            debugPrintStack(stackTrace: stackTrace);
            return _ErrorView(message: '$e');
          },
          data: (trophies) => _TrophyContentView(trophies: trophies),
        ),
      ),
    );
  }
}

class _TrophyContentView extends StatelessWidget {
  const _TrophyContentView({required this.trophies});

  final List<TrophyDto> trophies;

  static const List<_TrophyTab> _tabs = _TrophyTab.values;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(context),
          TabBar(
            tabs: [
              for (final tab in _tabs)
                Tab(text: '${tab.label} ${tab.filter(trophies).length}'),
            ],
            onTap: (index) => HapticsManager.light(),
          ),
          Expanded(
            child: TabBarView(
              children: [
                for (final tab in _tabs)
                  _TrophyList(
                    trophies: tab.filter(trophies),
                    emptyText: tab.emptyText,
                  ),
              ],
            ),
          ),
        ],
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
            '奖杯',
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// TAB 分类
enum _TrophyTab {
  unfinished('未完成', '还没有未完成的奖杯'),
  finished('已完成', '还没有完成任何奖杯'),
  all('全部', '暂无奖杯');

  const _TrophyTab(this.label, this.emptyText);

  final String label;
  final String emptyText;

  bool matches(TrophyDto trophy) => switch (this) {
    _TrophyTab.unfinished => !trophy.isFinished,
    _TrophyTab.finished => trophy.isFinished,
    _TrophyTab.all => true,
  };

  // 保持列表原有顺序，即按 sort 升序
  List<TrophyDto> filter(List<TrophyDto> trophies) =>
      trophies.where(matches).toList(growable: false);
}

class _TrophyList extends ConsumerWidget {
  const _TrophyList({required this.trophies, required this.emptyText});

  final List<TrophyDto> trophies;
  final String emptyText;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (trophies.isEmpty) {
      return _EmptyView(text: emptyText);
    }

    return RefreshIndicator(
      onRefresh: () =>
          ref.read(trophyListControllerProvider.notifier).refresh(),
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: trophies.length,
        separatorBuilder: (_, _) => Divider(
          height: 1,
          thickness: 1,
          color: context.colorScheme.outlineVariant,
        ),
        itemBuilder: (context, index) {
          final trophy = trophies[index];
          return TrophyItem(
            // sort 是全局排序号，同一条数据在三个 TAB 中保持稳定
            key: ValueKey('${trophy.trophyType.name}-${trophy.sort}'),
            trophy: trophy,
          );
        },
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.emoji_events_outlined,
            size: 48,
            color: context.colorScheme.outline,
          ),
          const SizedBox(height: 12),
          Text(text, style: context.textTheme.bodyMedium),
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
                ref.invalidate(trophyListControllerProvider);
              },
              child: const Text('重试'),
            ),
          ],
        ),
      ),
    );
  }
}
