import 'package:material_ui/material_ui.dart';

import '../../theme/tokens.dart';
import '../assets.dart';
import 'buttons.dart';

/// Large sage card on "Loslassen" (354 × 196, radius 40): illustration top
/// left, title + caption bottom left, chevron (or lock) on the right.
class ExerciseCard extends StatelessWidget {
  const ExerciseCard({
    super.key,
    required this.image,
    required this.imageSize,
    required this.title,
    required this.caption,
    required this.onTap,
    this.locked = false,
  });

  final String image;
  final Size imageSize;
  final String title;
  final String caption;
  final VoidCallback onTap;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: locked ? '$title (Premium)' : title,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: UnwindColors.surfaceSage,
            borderRadius: BorderRadius.circular(UnwindRadii.cardLarge),
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 6, 80, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: imageSize.width,
                      height: imageSize.height,
                      child: Image.asset(image, fit: BoxFit.contain),
                    ),
                    // Extra room between illustration and title (requested;
                    // Figma lets the title overlap the image's bottom edge).
                    const SizedBox(height: 14),
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: UnwindText.headingS),
                          const SizedBox(height: 4),
                          Text(caption, style: UnwindText.caption),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 26,
                top: 0,
                bottom: 0,
                child: Center(
                  child: locked
                      ? Image.asset(UnwindImages.lock, width: 32, height: 32)
                      : const ChevronCircle(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
