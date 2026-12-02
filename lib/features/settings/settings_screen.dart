import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/widgets/unwind_page.dart';
import '../../state/subscription.dart';
import '../../theme/tokens.dart';

/// "Einstellungen" tab. Not designed in Figma – holds the free/paid test toggle.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final paid = ref.watch(subscriptionProvider) == SubscriptionTier.paid;
    return UnwindPage(
      showBack: false,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text('Einstellungen', style: UnwindText.displayXL),
        ),
        const SizedBox(height: 32),
        Container(
          padding: const EdgeInsets.fromLTRB(24, 16, 16, 16),
          decoration: BoxDecoration(
            color: UnwindColors.surfaceSage,
            borderRadius: BorderRadius.circular(UnwindRadii.cardSmall),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Unwind Premium', style: UnwindText.headingS),
                    const SizedBox(height: 2),
                    Text(
                      paid ? 'Aktiv (Testmodus)' : 'Kostenlose Version',
                      style: UnwindText.bodyS
                          .copyWith(color: UnwindColors.textSecondary),
                    ),
                  ],
                ),
              ),
              Switch(
                value: paid,
                activeThumbColor: UnwindColors.white,
                activeTrackColor: UnwindColors.successTeal,
                inactiveThumbColor: UnwindColors.white,
                inactiveTrackColor: UnwindColors.surfaceSageDark,
                trackOutlineColor:
                    const WidgetStatePropertyAll(Colors.transparent),
                onChanged: (v) => ref
                    .read(subscriptionProvider.notifier)
                    .setTier(v ? SubscriptionTier.paid : SubscriptionTier.free),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Nur zum Testen – keine echte Zahlung.',
          style: UnwindText.caption.copyWith(color: UnwindColors.textTertiary),
        ),
      ],
    );
  }
}
