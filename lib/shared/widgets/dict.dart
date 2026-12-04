import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hearai/core/core.dart';
import 'package:hearai/features/home/data/models/dict_dto.dart';
import 'package:hearai/features/home/presentation/providers/dict_repository_provider.dart';
import 'package:material_ui/material_ui.dart';

import 'dialog.dart';
import 'phonetic_tag.dart';

void showDictModal(BuildContext context, String word) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierColor: AppColors.scrim,
    barrierLabel: 'Dictionary',
    pageBuilder: (context, animation, secondaryAnimation) {
      return _DictModal(word: word);
    },
    transitionDuration: const Duration(milliseconds: 300),
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final offsetAnimation = Tween<Offset>(
        begin: const Offset(0, -1),
        end: Offset.zero,
      ).animate(animation);
      return SlideTransition(position: offsetAnimation, child: child);
    },
  );
}

class _DictModal extends ConsumerStatefulWidget {
  final String word;
  const _DictModal({required this.word});

  @override
  ConsumerState<_DictModal> createState() => _DictModalState();
}

class _DictModalState extends ConsumerState<_DictModal> {
  late final _dictRepository = ref.read(dictRepositoryProvider);
  bool? existInWordBooks;
  DictDto? dict;

  @override
  void initState() {
    super.initState();

    _dictRepository.getDict(widget.word).then((value) {
      if (!mounted) return;
      setState(() {
        dict = value;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final modalHeight = screenHeight * 0.8;

    return Material(
      type: MaterialType.transparency,
      color: Colors.transparent,
      child: SizedBox(
        height: screenHeight,
        width: double.infinity,
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: modalHeight,
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.sheet,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(16),
                  ),
                ),
                child: SafeArea(
                  child: Stack(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [],
                      ),
                      dict == null
                          ? Center(child: Text("404"))
                          : Column(
                              children: [
                                Expanded(
                                  child: PageView.builder(
                                    itemCount: 1,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder: (context, index) {
                                      return _LocalDictView(
                                        key: ValueKey('local_ai'),
                                        dict: 'ai',
                                        dictName: 'AI词典',
                                        dictModel: dict!,
                                      );
                                    },
                                  ),
                                ),
                                _buildBottomActions(),
                              ],
                            ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: TextButton.icon(
              onPressed: () {
                HapticsManager.light();
                // 发音
              },
              icon: const Icon(
                Icons.play_circle,
                size: 24,
                color: AppColors.onSheet,
              ),
              label: Text('playSlow', style: TextStyle(fontSize: 16)),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.onSheet,
                alignment: Alignment.center,
                overlayColor: Colors.transparent,
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
    );
  }
}

// ---------------------------
// 本地词典视图（保持不变）
// ---------------------------

class _LocalDictView extends ConsumerStatefulWidget {
  final String dict;
  final String dictName;
  final DictDto dictModel;

  const _LocalDictView({
    super.key,
    required this.dict,
    required this.dictName,
    required this.dictModel,
  });

  @override
  ConsumerState<_LocalDictView> createState() => _LocalDictViewState();
}

class _LocalDictViewState extends ConsumerState<_LocalDictView> {
  late final _dictRepository = ref.read(dictRepositoryProvider);
  bool _isReported = false;

  void _badDict(String dictType) {
    if (_isReported) return;

    HapticsManager.light();
    _dictRepository
        .badFeedback(widget.dictModel.word)
        .then((value) {
          if (!mounted) return;
          showNotify(context: context, title: "reportSuccess");
          setState(() {
            _isReported = true;
          });
        })
        .catchError((error) {});
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: ListView(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: c.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  widget.dictName,
                  style: t.labelMedium!.copyWith(color: c.onPrimary),
                ),
              ),
              const SizedBox(width: 10),
              IconButton(
                icon: Icon(
                  Icons.thumb_down,
                  color: _isReported ? c.secondary : c.error,
                  size: 22,
                ),
                onPressed: _isReported
                    ? null
                    : () {
                        _badDict(widget.dictName);
                      },
              ),
            ],
          ),
          const SizedBox(height: 16),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    HapticsManager.light();
                    Clipboard.setData(
                      ClipboardData(text: widget.dictModel.word),
                    );
                    showNotify(context: context, title: "copied");
                  },
                  child: Text(widget.dictModel.word),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    PhoneticTag(
                      prefix: "phonetic_en_1",
                      text: widget.dictModel.ukPhonetic,
                    ),
                    const SizedBox(width: 6),
                    PhoneticTag(
                      prefix: "phonetic_en_2",
                      text: widget.dictModel.usPhonetic,
                    ),
                  ],
                ),
                const SizedBox(height: 36),
                Text(
                  widget.dictModel.translation.isNotEmpty
                      ? widget.dictModel.translation
                      : '完蛋，找不到这个单词的释义...',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
