import 'package:material_ui/material_ui.dart';

import '../../theme/tokens.dart';

/// Figma "btn-sm-13": 20 px high tag. Selected = sage, otherwise sage-dark.
class TagChip extends StatelessWidget {
  const TagChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.minWidth = 0,
    this.horizontalPadding = 18,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final double minWidth;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        constraints: BoxConstraints(minWidth: minWidth),
        height: UnwindSpacing.chipHeight,
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        decoration: BoxDecoration(
          color:
              selected ? UnwindColors.accentSage : UnwindColors.surfaceSageDark,
          borderRadius: BorderRadius.circular(UnwindRadii.chip),
        ),
        child: Center(
          widthFactor: 1,
          child: Text(
            label,
            style: UnwindText.uiLabel
                .copyWith(fontWeight: FontWeight.w400, height: 1),
          ),
        ),
      ),
    );
  }
}
