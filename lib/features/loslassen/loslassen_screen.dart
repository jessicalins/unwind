import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../routing/routes.dart';
import '../../shared/assets.dart';
import '../../shared/widgets/exercise_card.dart';
import '../../shared/widgets/unwind_page.dart';
import '../../state/subscription.dart';
import '../../theme/tokens.dart';

class LoslassenScreen extends ConsumerWidget {
  const LoslassenScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resetUnlocked =
        ref.watch(canUseProvider(PaidFeature.threeMinuteReset));
    return UnwindPage(
      children: [
        const SizedBox(height: 30),
        Text('Loslassen.', style: UnwindText.displayXL),
        const SizedBox(height: 20),
        // One line in Figma; scale down slightly instead of wrapping/clipping.
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            'Eine kurze Übung, um den Kopf frei zu bekommen.',
            style: UnwindText.bodyM,
            maxLines: 1,
          ),
        ),
        const SizedBox(height: 55),
        ExerciseCard(
          image: UnwindImages.womanCouch,
          imageSize: const Size(174, 155),
          title: 'Loslassen-Übung',
          caption: 'Dauert ca. 2 Minuten',
          onTap: () => context.push(Routes.uebung),
        ),
        const SizedBox(height: 53),
        ExerciseCard(
          image: UnwindImages.manWalking,
          imageSize: const Size(154, 137),
          title: '3-Minuten-Reset',
          caption: 'Für dich personalisiert,\nnach Stimmung & Energie',
          locked: !resetUnlocked,
          // The router sends locked users to the paywall.
          onTap: () => context.push(Routes.reset),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
