import 'package:hearai/features/home/data/models/report_sentence_dto.dart';
import 'package:hearai/features/home/data/models/sentence_dto.dart';
import 'package:hearai/features/home/data/repositories/sentence_repository.dart';
import 'package:hearai/features/home/presentation/providers/sentence_repository_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sentence_controller.g.dart';

@riverpod
class SentenceController extends _$SentenceController {
  late final SentenceRepository _repo = ref.read(sentenceRepositoryProvider);

  // 追加请求进行中，防止快速翻页重复请求
  bool _loadingMore = false;

  /// 只有首次进入（或 invalidate 重建）时取初始数据
  @override
  Future<List<SentenceDto>> build() async {
    _loadingMore = false;
    return _repo.getSentences();
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || _loadingMore) return;

    _loadingMore = true;
    try {
      final next = await _repo.getNextSentences();

      // 接口可能重复返回边界那条，用 taskId 去重（Set.add 返回 true 表示首次出现）
      final ids = current.map((e) => e.taskId).toSet();
      final appended = next.where((e) => ids.add(e.taskId)).toList();

      // 关键：必须给 state 赋「新的 List 实例」。
      // 原地 current.addAll(...) 不会走 state setter，监听者收不到通知，when(data:) 也不会重建。
      state = AsyncData([...current, ...appended]);
    } catch (e, stackTrace) {
      // 失败只丢这一页：state 保持不动，页面不会整屏变 error，下次翻页自然重试
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      _loadingMore = false;
    }
  }

  Future<void> report(ReportSentenceDto body) async {
    await _repo.report(body);
  }
}
