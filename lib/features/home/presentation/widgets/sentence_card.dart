import 'package:flutter/material.dart';
import 'package:hearai/core/core.dart';
import 'package:hearai/features/home/home.dart';

/// 单词卡
class SentenceCard extends StatefulWidget {
  const SentenceCard({
    super.key,
    required this.sentenceDto,
    required this.onResult,
  });

  final SentenceDtoModel sentenceDto;
  final Function(int thinkingTime, int clickCount) onResult;

  @override
  State<SentenceCard> createState() => _SentenceCardState();
}

class _SentenceCardState extends State<SentenceCard> {
  // 思考计数器
  final Stopwatch _stopwatch = Stopwatch();
  int _clickCount = 0;

  @override
  void initState() {
    super.initState();

    _stopwatch.reset();
    _stopwatch.start();

    playPronunciation();
  }

  @override
  void dispose() {
    AudioManager.instance.stop();
    _stopwatch.stop();
    final int thinkingTime = _stopwatch.elapsedMilliseconds;
    widget.onResult(thinkingTime, _clickCount);

    super.dispose();
  }

  void playPronunciation() async {
    if (widget.sentenceDto.pronUrl != null) {
      // await AudioManager.instance.playUrl(widget.sentenceDto.pronUrl!);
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
    return GestureDetector(
      onTap: () => {
        setState(() {
          _clickCount += 1;
        }),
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
