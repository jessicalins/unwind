import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../routing/routes.dart';
import '../../shared/assets.dart';
import '../../shared/widgets/buttons.dart';
import '../../shared/widgets/unwind_page.dart';
import '../../theme/tokens.dart';

/// "Das könnte dir jetzt helfen:" – one suggested exercise. Paid only.
class SuggestionScreen extends StatelessWidget {
  const SuggestionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return UnwindPage(
      children: [
        const SizedBox(height: 18),
        Text(
          'Das könnte dir\njetzt helfen:',
          style: UnwindText.displayXL.copyWith(height: 58 / 48),
        ),
        const SizedBox(height: 36),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: UnwindColors.accentSage),
            borderRadius: BorderRadius.circular(UnwindRadii.cardSmall),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // The exported illustration already contains the divider line
              // at its bottom edge, so it is aligned to the bottom of this box.
              SizedBox(
                height: 270,
                child: OverflowBox(
                  maxWidth: 382,
                  maxHeight: 340,
                  alignment: Alignment.bottomCenter,
                  child: Image.asset(UnwindImages.joggingWoman,
                      width: 382, height: 340),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(17, 15, 17, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Locker bewegen.',
                      style: UnwindText.headingS
                          .copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text('ca. 3 Minuten, Audio-geführt',
                        style: UnwindText.bodyS.copyWith(fontSize: 13)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 60),
        Center(
          child: PillButton(
            label: 'Jetzt starten',
            onPressed: () => context.push(Routes.resetAktivierung),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
