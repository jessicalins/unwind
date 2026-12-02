import 'package:material_ui/material_ui.dart';

import '../../theme/tokens.dart';

/// Small progress dots under the breathing exercise.
class StepDots extends StatelessWidget {
  const StepDots({super.key, required this.count, required this.filled});

  final int count;
  final int filled;

  @override
  Widget build(BuildContext context) {
    final size = count == 1 ? 10.0 : 6.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          Container(
            width: size,
            height: size,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: i < filled
                  ? UnwindColors.accentSage
                  : UnwindColors.surfaceSageDark,
            ),
          ),
      ],
    );
  }
}
