import 'package:hearai/core/core.dart';
import 'package:hearai/features/home/data/models/sentence_dto.dart';
import 'package:hearai/features/home/presentation/widgets/slice_words.dart';
import 'package:material_ui/material_ui.dart';

/// 单词卡
class SentenceCard extends StatefulWidget {
  const SentenceCard({
    super.key,
    required this.sentenceDto,
    required this.onResult,
    this.active = false,
  });

  final SentenceDto sentenceDto;
  final Function(int thinkingTime, int clickCount) onResult;

  /// 该页是否已真正被选中（PageView 会提前构建缓存区里的下一页，
  /// 不能拿 initState 当作"开始播放"的时机）
  final bool active;

  @override
  State<SentenceCard> createState() => _SentenceCardState();
}

class _SentenceCardState extends State<SentenceCard> {
  // 思考计数器
  final Stopwatch _stopwatch = Stopwatch();
  int _clickCount = 0;
  // 本页是否已被真正选中过（只触发一次）。PageView 会提前构建缓存区里的
  // 下一页，不能拿 initState 当作计时/播放的起点
  bool _activated = false;

  @override
  void initState() {
    super.initState();

    _stopwatch.reset();
  }

  /// 页面首次被选中：同步启动思考计时（不能有延迟，否则计时偏小），
  /// 并播一次发音（播放放到帧末，避免在 build 过程中触发异步副作用）。
  void _maybeActivate() {
    if (_activated || !widget.active) return;
    _activated = true;
    _stopwatch.start();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) playPronunciation(_clickCount);
    });
  }

  @override
  void dispose() {
    _stopwatch.stop();

    // 只上报真正被浏览过的卡片：PageView 缓存区预构建、队列整体替换等
    // 情况下从未激活的卡不该给后端发 report
    if (_activated) {
      final int thinkingTime = _stopwatch.elapsedMilliseconds;
      widget.onResult(thinkingTime, _clickCount);
    }

    super.dispose();
  }

  void playPronunciation(int clickCount) async {
    if (widget.sentenceDto.pronUrl != null) {
      // clickCount 每增加1，则 speed 每减小 0.1
      double speed = (1.0 - clickCount * 0.1).clamp(0.6, 1.0);
      await AudioManager.instance.playUrl(
        widget.sentenceDto.pronUrl!,
        speed: speed,
      );
    }
  }

  Widget _showOnlyIcon() {
    // 显示音乐图标
    return Icon(Icons.music_note, size: 120);
  }

  Widget _showOnlyWords(int hiddenPercent) {
    // 显示 n% 文字
    return SliceWords(
      words: widget.sentenceDto.tokenizeWords,
      hiddenPercent: hiddenPercent,
    );
  }

  Widget _showWordsAndTrans(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min, // 避免 Column 占满高度
      children: [
        SliceWords(words: widget.sentenceDto.tokenizeWords, hiddenPercent: 0),
        const SizedBox(height: 52),
        Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
          child: Text(widget.sentenceDto.translation),
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    if (widget.sentenceDto.tokenizeWords.length <= 2) {
      // 语句太短
      switch (_clickCount) {
        case 0:
          return _showOnlyIcon();
        case 1:
          return _showOnlyWords(100);
        case 2:
          return _showOnlyWords(0);
        default:
          return _showWordsAndTrans(context);
      }
    } else if (widget.sentenceDto.tokenizeWords.length <= 4) {
      // 语句越长，步骤越多
      switch (_clickCount) {
        case 0:
          return _showOnlyIcon();
        case 1:
          return _showOnlyWords(100);
        case 2:
          return _showOnlyWords(50);
        case 3:
          return _showOnlyWords(0);
        default:
          return _showWordsAndTrans(context);
      }
    } else {
      switch (_clickCount) {
        case 0:
          return _showOnlyIcon();
        case 1:
          return _showOnlyWords(100);
        case 2:
          return _showOnlyWords(70);
        case 3:
          return _showOnlyWords(40);
        case 4:
          return _showOnlyWords(0);
        case 5:
        default:
          return _showWordsAndTrans(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    _maybeActivate();

    return GestureDetector(
      onTap: () => {
        setState(() {
          _clickCount += 1;
        }),
        playPronunciation(_clickCount),
      },
      child: Container(
        color: Colors.transparent, // 设置透明背景色也能使其可点击
        margin: const EdgeInsets.all(AppDimensions.md),
        alignment: Alignment.center,
        child: Transform.translate(
          offset: Offset(0, -AppDimensions.xxxl),
          child: _buildContent(context),
        ),
      ),
    );
  }
}
