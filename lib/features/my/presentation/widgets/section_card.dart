import 'package:hearai/core/core.dart';
import 'package:material_ui/material_ui.dart';

/// 描边分组框：四边一条线，顶线在标题处断开（fieldset 那种）。
class SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const SectionCard({super.key, required this.title, required this.children});

  static const double radius = 12.0;
  static const double labelSize = 13.0;

  /// 标题距左边框 / 顶线上移量
  static const double labelLeft = 14.0;
  static const double labelUp = labelSize / 2;

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;

    // height: 1 让文字行盒高度等于字号，于是 top: -labelUp 就能把它
    // 正好压在线上，不用量尺寸。ColoredBox 遮住顶线，形成断口。
    final label = ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Text(
          title,
          style: (Theme.of(context).textTheme.bodyMedium ?? const TextStyle())
              .copyWith(
                fontSize: labelSize,
                height: 1,
                fontWeight: FontWeight.w600,
                color: c.primary,
              ),
        ),
      ),
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.lg,
        AppDimensions.sm + labelUp,
        AppDimensions.lg,
        AppDimensions.sm,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(radius),
              border: Border.all(color: c.outlineVariant),
            ),
            // 只裁内容，让水波纹不溢出圆角
            child: ClipRRect(
              borderRadius: BorderRadius.circular(radius),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < children.length; i++) ...[
                      children[i],
                      if (i != children.length - 1)
                        Divider(
                          height: 1,
                          thickness: 1,
                          color: c.outlineVariant,
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          Positioned(left: labelLeft, top: -labelUp, child: label),
        ],
      ),
    );
  }
}
