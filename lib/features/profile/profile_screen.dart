import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/mock_data.dart';
import '../../routing/routes.dart';
import '../../shared/assets.dart';
import '../../shared/widgets/buttons.dart';
import '../../shared/widgets/tag_chip.dart';
import '../../shared/widgets/unwind_page.dart';
import '../../state/subscription.dart';
import '../../theme/tokens.dart';
import '../home/parked_dialog.dart';

/// "Du" tab. Not designed in Figma – a simple overview built only from
/// existing components, tokens and data.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final paid = ref.watch(subscriptionProvider) == SubscriptionTier.paid;
    final parked = ref.watch(parkedItemsProvider);
    const calmEvenings = 1; // one checked day in the week tracker mock

    return UnwindPage(
      showBack: false,
      children: [
        Row(
          children: [
            Expanded(child: Text('Du.', style: UnwindText.displayXL)),
            ClipOval(
              child: Image.asset(UnwindImages.avatar, width: 72, height: 72),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(MockData.userName, style: UnwindText.headingS),
        const SizedBox(height: 2),
        Text(
          paid ? 'Unwind Premium' : 'Kostenlose Version',
          style: UnwindText.bodyS.copyWith(color: UnwindColors.textSecondary),
        ),
        const SizedBox(height: 32),
        _Card(
          color: UnwindColors.surfaceSage,
          children: [
            Text('Diese Woche', style: UnwindText.bodyS),
            const SizedBox(height: 6),
            Text(
              '$calmEvenings von ${MockData.weekdays.length} Abenden '
              'abgeschaltet',
              style: UnwindText.headingS,
            ),
          ],
        ),
        const SizedBox(height: 16),
        _Card(
          color: UnwindColors.surfaceLavender,
          children: [
            Text('Das hilft dir beim Abschalten:', style: UnwindText.bodyS),
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final h in MockData.recentHelpers) TagChip(label: h),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: parked.isEmpty
              ? () => context.go(Routes.gedanken)
              : () => showParkedDialog(context, startWithList: true),
          child: _Card(
            border: true,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Für morgen geparkt', style: UnwindText.bodyS),
                        const SizedBox(height: 6),
                        Text(
                          parked.isEmpty
                              ? 'Noch nichts abgelegt'
                              : parked.length == 1
                                  ? '1 Ding'
                                  : '${parked.length} Dinge',
                          style: UnwindText.headingS,
                        ),
                      ],
                    ),
                  ),
                  const ChevronCircle(),
                ],
              ),
            ],
          ),
        ),
        if (!paid) ...[
          const SizedBox(height: 32),
          Center(
            child: PillButton(
              label: '7 Tage kostenlos testen',
              onPressed: () => context.push(Routes.premium),
            ),
          ),
        ],
        const SizedBox(height: 40),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.children, this.color, this.border = false});

  final List<Widget> children;
  final Color? color;
  final bool border;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 20, 20, 20),
      decoration: BoxDecoration(
        color: color,
        border: border
            ? Border.all(color: UnwindColors.accentSage, width: 2)
            : null,
        borderRadius: BorderRadius.circular(UnwindRadii.cardSmall),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}
