import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hearai/core/core.dart';
import 'package:hearai/features/home/home.dart';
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
  // 剩余不足这么多页时才开始追加请求，给网络留出缓冲
  static const int _prefetchAhead = 5;

  @override
  void initState() {
    super.initState();
    // 首屏数据已由 build() 里的 getSentences 提供；
    // 注意 onPageChanged 不会为第 0 页触发，所以这里只起锁定计时器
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

    return Scaffold(
      appBar: null,
      body: sentenceAsync.when(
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
                    SentenceDtoModel sentenceDto = sentences[index];
                    return SentenceCard(
                      sentenceDto: sentenceDto,
                      onResult: (int thinkingTime, int clickCount) async {
                        await ref
                            .read(sentenceControllerProvider.notifier)
                            .report(
                              ReportSentenceDtoModel(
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
                        onPressed: () {
                          HapticsManager.light();
                          context.push(RoutePaths.setting);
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
