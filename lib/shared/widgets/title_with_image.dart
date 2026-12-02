import 'package:material_ui/material_ui.dart';

import '../../theme/tokens.dart';

/// Large serif title with an illustration to its right
/// ("Gedanken abladen.", "Für morgen bearbeiten.").
/// On narrow screens the title scales down instead of breaking mid-word.
class TitleWithImage extends StatelessWidget {
  const TitleWithImage({
    super.key,
    required this.title,
    required this.image,
    required this.imageSize,
    this.imageOffset = Offset.zero,
    this.titleTopPadding = 0,
  });

  final String title;
  final String image;
  final Size imageSize;

  /// Visual nudge of the image (does not affect layout), to match Figma.
  final Offset imageOffset;
  final double titleTopPadding;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: titleTopPadding),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.topLeft,
              child: Text(title, style: UnwindText.displayXL),
            ),
          ),
        ),
        Transform.translate(
          offset: imageOffset,
          child: Image.asset(
            image,
            width: imageSize.width,
            height: imageSize.height,
          ),
        ),
      ],
    );
  }
}
