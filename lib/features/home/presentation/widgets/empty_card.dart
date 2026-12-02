import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hearai/core/core.dart';
import 'package:material_ui/material_ui.dart';

// 空白卡片
class EmptyCard extends ConsumerStatefulWidget {
  const EmptyCard({super.key});

  @override
  ConsumerState<EmptyCard> createState() => _EmptyCardState();
}

class _EmptyCardState extends ConsumerState<EmptyCard> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Excellent !",
            textAlign: TextAlign.center,
            style: context.textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          Text(
            "明天见，Bye ~",
            textAlign: TextAlign.center,
            style: context.textTheme.headlineSmall,
          ),
        ],
      ),
    );
  }
}
