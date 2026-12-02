import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../routing/routes.dart';
import '../../shared/assets.dart';
import '../../shared/widgets/buttons.dart';
import '../../shared/widgets/success_check.dart';
import '../../shared/widgets/unwind_page.dart';
import '../../theme/tokens.dart';

/// "Gut gemacht." with mood picker – end of the 3-Minuten-Reset. Paid only.
class ResetDoneScreen extends StatefulWidget {
  const ResetDoneScreen({super.key});

  @override
  State<ResetDoneScreen> createState() => _ResetDoneScreenState();
}

class _ResetDoneScreenState extends State<ResetDoneScreen> {
  static const _moods = [
    (icon: UnwindIcons.moodGood, label: 'Fühlt sich gut an'),
    (icon: UnwindIcons.moodNeutral, label: 'Neutral'),
    (icon: UnwindIcons.moodBad, label: 'Nicht\nso gut'),
  ];

  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return UnwindPage(
      crossAxisAlignment: CrossAxisAlignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 43),
      children: [
        const SizedBox(height: 62),
        Text('Gut gemacht.', style: UnwindText.displayL),
        const SizedBox(height: 60),
        const SuccessCheck(size: 110),
        const SizedBox(height: 70),
        Text('Wie fühlst du dich jetzt?',
            style: UnwindText.bodyL.copyWith(fontSize: 21)),
        const SizedBox(height: 42),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < _moods.length; i++)
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selected = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    // 115 px in Figma; grows for two-line labels.
                    constraints: const BoxConstraints(minHeight: 115),
                    padding: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: i == _selected
                          ? UnwindColors.surfaceSageDark
                          : Colors.transparent,
                      border: Border.all(
                        color: i == _selected
                            ? UnwindColors.textPrimary
                            : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius:
                          BorderRadius.circular(UnwindRadii.cardSmall),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 14),
                        _MoodIcon(_moods[i].icon),
                        const SizedBox(height: 6),
                        Text(
                          _moods[i].label,
                          style: UnwindText.bodyS
                              .copyWith(fontSize: 13, height: 22 / 13),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 89),
        PillButton(
            label: 'Speichern', onPressed: () => context.go(Routes.home)),
        const SizedBox(height: 40),
      ],
    );
  }
}

/// The exported mood SVGs use different canvases (48 px for "good", 72 px
/// with padding for the emoji ones); render each so the faces match (≈ 46 px).
class _MoodIcon extends StatelessWidget {
  const _MoodIcon(this.asset);

  final String asset;

  @override
  Widget build(BuildContext context) {
    final canvas = asset == UnwindIcons.moodGood ? 48.0 : 72.0;
    return SizedBox.square(
      dimension: 50,
      child: OverflowBox(
        maxWidth: canvas * 50 / 48,
        maxHeight: canvas * 50 / 48,
        child: SvgPicture.asset(
          asset,
          width: canvas * 50 / 48,
          height: canvas * 50 / 48,
        ),
      ),
    );
  }
}
