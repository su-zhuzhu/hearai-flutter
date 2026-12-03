import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hearai/core/core.dart';
import 'package:hearai/features/home/data/models/report_sentence_dto.dart';
import 'package:hearai/features/home/data/models/sentence_dto.dart';
import 'package:hearai/features/home/data/services/controllers/sentence_controller.dart';
import 'package:hearai/features/home/presentation/widgets/empty_card.dart';
import 'package:hearai/features/home/presentation/widgets/sentence_card.dart';
import 'package:hearai/features/user/presentation/controllers/user_controller.dart';
import 'package:material_ui/material_ui.dart';

// 主页
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  // 底部文字提示区，当为空字符串时会隐藏底部提示区
  String _hint = '';
  // 是否锁住滚动
  bool _lockScroll = true;
  // 切页后延迟显示提示、解锁滚动的定时器
  Timer? _hintTimer;
  // 当前选中的页；只有这一页的卡片才允许自动播放发音
  int _currentIndex = 0;
  // 上一次已知的词汇量等级，用来判断用户是不是真的改了难度
  int? _sentenceLevel;
  // 改了难度但还没回到首页：首页被盖住时不能重建，
  // 否则新队列第 0 页的卡片会立刻自动播放发音
  bool _pendingReload = false;
  // 剩余不足这么多页时才开始追加请求，给网络留出缓冲
  static const int _prefetchAhead = 5;

  @override
  void initState() {
    super.initState();
    // 首屏数据已由 build() 里的 getSentences 提供；
    // 注意 onPageChanged 不会为第 0 页触发，所以这里只起锁定计时器
    _resetLock();

    // 难度监听要建在共享的 userControllerProvider 上，先读一次当前等级作种子，
    // 这样 build() 里的 listen 只会对「之后真的改了」才反应
    _sentenceLevel = ref.read(
      userControllerProvider.select((value) => value.value?.sentenceLevel),
    );
  }

  /// 按最新难度重建队列：invalidate 重跑 build() 取队列，
  /// loading 期间旧 PageView 整体拆除，新数据到达后从第 0 页全新重建
  void _reloadQueue() {
    setState(() {
      _currentIndex = 0;
    });
    ref.invalidate(sentenceControllerProvider);
    _resetLock();
  }

  @override
  void dispose() {
    _hintTimer?.cancel();
    super.dispose();
  }

  /// 新一页开始：隐藏提示 + 重新锁定，3s 后再提示并解锁
  void _resetLock() {
    _hintTimer?.cancel();
    setState(() {
      // 空字符串会隐藏提示区
      _hint = '';
      // 重新锁定
      _lockScroll = true;
    });

    // 3s 后显示提示、解锁滚动
    _hintTimer = Timer(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() {
        _hint = 'Perfect! 让我们继续';
        _lockScroll = false;
      });
    });
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
    _resetLock();

    // 这里用 read 而不是 watch：只是想读一下当前长度来判断阈值，
    // 列表真正变长时 build() 的 watch 会负责重建
    final sentences = ref.read(sentenceControllerProvider).value ?? const [];
    debugPrint('当前页：$index，列表长度：${sentences.length}');
    if (index < sentences.length - _prefetchAhead) return;

    // 追加下一页：controller 内部会把新数据拼进 state，
    // 拼成功后 build() 的 watch 自动重建，sentences 就变长了
    ref.read(sentenceControllerProvider.notifier).loadMore();
  }

  @override
  Widget build(BuildContext context) {
    final sentenceAsync = ref.watch(sentenceControllerProvider);

    // 难度存在服务端，队列只能靠 invalidate 重取
    ref.listen(
      userControllerProvider.select((value) => value.value?.sentenceLevel),
      (previous, next) {
        // 加载中 / 请求失败时等级为 null，不参与判断
        if (next == null) return;
        // 首次拿到等级只记录，否则冷启动会白重取一次队列
        if (_sentenceLevel == null || next == _sentenceLevel) {
          _sentenceLevel = next;
          return;
        }
        // 此刻首页还被「我的」/「设置」盖着，只记标记，
        // 真正重建等 pop 回首页再做，否则会提前播放新音频
        _sentenceLevel = next;
        _pendingReload = true;
      },
    );

    return Scaffold(
      appBar: null,
      // skipLoadingOnRefresh: false => invalidate 重取时会显示 loading，
      // 整棵数据子树（含 PageView）随之重建，等同首屏加载
      body: sentenceAsync.when(
        skipLoadingOnRefresh: false,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, stackTrace) {
          debugPrintStack(stackTrace: stackTrace);
          return Center(child: Text('Error: $e'));
        },
        data: (sentences) {
          return SafeArea(
            child: Stack(
              alignment: const Alignment(0, -0.4),
              children: [
                PageView.builder(
                  onPageChanged: _onPageChanged,
                  physics: _lockScroll
                      ? const NeverScrollableScrollPhysics()
                      : const _OnlyNextPagePhysics(),
                  scrollDirection: Axis.vertical,
                  // 只有服务端取尽了才多出一页「明天见」，追加途中不会露出空尾页
                  itemCount: sentences.length,
                  itemBuilder: (context, index) {
                    if (index >= sentences.length) {
                      return const EmptyCard();
                    }
                    SentenceDto sentenceDto = sentences[index];
                    return SentenceCard(
                      // 按内容给 key：队列整体替换后新句子拿到全新 State，
                      // 不会继承旧卡的点击计数/激活标记
                      key: ValueKey(sentenceDto.taskId),
                      sentenceDto: sentenceDto,
                      active: index == _currentIndex,
                      onResult: (int thinkingTime, int clickCount) async {
                        await ref
                            .read(sentenceControllerProvider.notifier)
                            .report(
                              ReportSentenceDto(
                                taskId: sentenceDto.taskId,
                                hintCount: clickCount,
                                thinkingTime: thinkingTime,
                              ),
                            );
                      },
                    );
                  },
                ),
                // 顶部按钮区
                Positioned(
                  top: 4,
                  right: 10,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        onPressed: () async {
                          HapticsManager.light();
                          await context.push(RoutePaths.my);
                          // 回来后再按新难度重建；期间没改难度就什么都不做
                          if (!mounted || !_pendingReload) return;
                          _pendingReload = false;
                          _reloadQueue();
                        },
                        icon: const Icon(Icons.settings),
                      ),
                    ],
                  ),
                ),
                // 底部提示区
                if (_hint != '')
                  Positioned(
                    bottom: 20,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.arrow_upward),
                        ),
                        Text(_hint, style: context.textTheme.bodySmall),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// 只允许滑到下一页，禁止回退到上一页。
class _OnlyNextPagePhysics extends ScrollPhysics {
  const _OnlyNextPagePhysics({super.parent});

  @override
  _OnlyNextPagePhysics applyTo(ScrollPhysics? ancestor) {
    return _OnlyNextPagePhysics(parent: buildParent(ancestor));
  }

  @override
  double applyBoundaryConditions(ScrollMetrics position, double value) {
    final vp = position.viewportDimension;
    if (vp <= 0) return super.applyBoundaryConditions(position, value);

    // 页面起始位置 — 只在你滑到新页面后才更新，是固定边界
    final pageStart = (position.pixels ~/ vp).toDouble() * vp;

    if (value < pageStart) {
      return value - pageStart;
    }

    return super.applyBoundaryConditions(position, value);
  }
}
