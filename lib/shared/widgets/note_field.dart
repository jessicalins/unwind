import 'package:material_ui/material_ui.dart';

import '../../theme/tokens.dart';

/// Large rounded writing area (Gedanken abladen, Für morgen bearbeiten).
class NoteField extends StatelessWidget {
  const NoteField({
    super.key,
    required this.controller,
    required this.height,
    this.trailing,
    this.hint,
  });

  final TextEditingController controller;
  final double height;
  final Widget? trailing;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: UnwindColors.backgroundSecondary,
        borderRadius: BorderRadius.circular(UnwindRadii.input),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(26, 26, 26, 70),
            child: TextField(
              controller: controller,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              cursorColor: UnwindColors.textPrimary,
              style: UnwindText.bodyS.copyWith(height: 18 / 14),
              decoration: InputDecoration.collapsed(
                hintText: hint,
                hintStyle:
                    UnwindText.bodyS.copyWith(color: UnwindColors.textTertiary),
              ),
            ),
          ),
          if (trailing != null)
            Positioned(right: 23, bottom: 25, child: trailing!),
        ],
      ),
    );
  }
}
