import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../data/mock_data.dart';
import '../../routing/routes.dart';
import '../../shared/assets.dart';
import '../../shared/widgets/buttons.dart';
import '../../shared/widgets/success_check.dart';
import '../../shared/widgets/tag_chip.dart';
import '../../theme/tokens.dart';
import 'parked_dialog.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // After "Gedanken abladen" → "Speichern und beenden" the flow returns here
    // and shows the "3 Dinge sicher für morgen geparkt" modal.
    ref.listen(showParkedSummaryProvider, (_, added) {
      if (added > 0) {
        ref.read(showParkedSummaryProvider.notifier).state = 0;
        showParkedDialog(context, startWithList: false, added: added);
      }
    });
    // The "Dinge für morgen" card only appears once something is parked.
    final hasParked = ref.watch(parkedItemsProvider).isNotEmpty;

    final top = MediaQuery.paddingOf(context).top;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(41, top + 31, 41, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text('Hallo\n${MockData.userName},',
                    style: UnwindText.displayXL),
              ),
              ClipOval(
                child: Image.asset(UnwindImages.avatar, width: 88, height: 88),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const _WeekTracker(),
          const SizedBox(height: 30),
          Text(
            'Das hat dir in letzter Zeit beim Abschalten geholfen:',
            style: UnwindText.bodyS,
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final h in MockData.recentHelpers) TagChip(label: h)
            ],
          ),
          const SizedBox(height: 37),
          Text('Was muss aus deinem Kopf raus?', style: UnwindText.bodyS),
          const SizedBox(height: 21),
          _StressCard(onTap: () => context.go(Routes.loslassen)),
          const SizedBox(height: 22),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _JournalCard(
                    fullWidth: !hasParked,
                    onTap: () => context.go(Routes.gedanken),
                  ),
                ),
                if (hasParked) ...[
                  const SizedBox(width: 15),
                  Expanded(
                    child: _ParkedCard(
                      onTap: () =>
                          showParkedDialog(context, startWithList: true),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WeekTracker extends StatelessWidget {
  const _WeekTracker();

  @override
  Widget build(BuildContext context) {
    // 40 px circles as in Figma; they shrink on screens too narrow for 7.
    return LayoutBuilder(builder: (context, constraints) {
      final n = MockData.weekdays.length;
      final circle =
          ((constraints.maxWidth - (n - 1) * 4) / n).clamp(0.0, 40.0);
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (var i = 0; i < n; i++)
            Column(
              children: [
                Text(
                  MockData.weekdays[i],
                  style: UnwindText.bodyS.copyWith(
                      fontSize: 15, color: UnwindColors.textSecondary),
                ),
                const SizedBox(height: 6),
                Container(
                  width: circle,
                  height: circle,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i == MockData.completedDayIndex
                        ? UnwindColors.accentSage
                        : UnwindColors.surfaceSage,
                  ),
                  alignment: Alignment.center,
                  child: i == MockData.completedDayIndex
                      ? ThinCheck(size: circle * 0.6)
                      : null,
                ),
              ],
            ),
        ],
      );
    });
  }
}

class _StressCard extends StatelessWidget {
  const _StressCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 145),
        padding: const EdgeInsets.fromLTRB(24, 3, 26, 14),
        decoration: BoxDecoration(
          color: UnwindColors.surfaceSage,
          borderRadius: BorderRadius.circular(UnwindRadii.cardLarge),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 56,
                    height: 62,
                    child: Image.asset(UnwindImages.stressGirl),
                  ),
                  Text('Hoher Stress?', style: UnwindText.headingS),
                  const SizedBox(height: 2),
                  Text(
                    'Tippe, um runterzukommen.\n(~3 Min)',
                    style: UnwindText.bodyS
                        .copyWith(fontSize: 15, height: 20 / 15),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const ChevronCircle(),
          ],
        ),
      ),
    );
  }
}

class _JournalCard extends StatelessWidget {
  const _JournalCard({required this.onTap, this.fullWidth = false});

  final VoidCallback onTap;

  /// Alone in the row (nothing parked yet): use the stress card's chevron.
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 145),
        decoration: BoxDecoration(
          color: UnwindColors.surfaceLavender,
          borderRadius: BorderRadius.circular(UnwindRadii.cardLarge),
        ),
        // Full width: same right inset as the stress card so chevrons align.
        padding: EdgeInsets.fromLTRB(20, 22, fullWidth ? 26 : 18, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(UnwindIcons.journal, width: 23, height: 19),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    // Alone in the row the card is wide: two lines instead
                    // of the narrow card's four.
                    fullWidth
                        ? 'Schreib einfach drauflos.\nKeine Struktur. Einfach loslassen.'
                        : 'Schreib einfach\ndrauflos.\nKeine Struktur.\nEinfach loslassen.',
                    style: UnwindText.uiLabel.copyWith(
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                      height: 16 / 13,
                      color: UnwindColors.textSecondary,
                    ),
                  ),
                ),
                fullWidth
                    ? const ChevronCircle()
                    : const ChevronCircle(size: 20, strokeWidth: 1.2),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ParkedCard extends StatelessWidget {
  const _ParkedCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = UnwindText.uiLabel.copyWith(
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      height: 16 / 13,
      color: UnwindColors.textTertiary,
    );
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 145),
        decoration: BoxDecoration(
          border: Border.all(color: UnwindColors.accentSage, width: 2),
          borderRadius: BorderRadius.circular(UnwindRadii.cardLarge),
        ),
        padding: const EdgeInsets.fromLTRB(19, 18, 14, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(UnwindIcons.moon, width: 23, height: 21),
            const SizedBox(height: 10),
            Text('Du hast Dinge für\nmorgen abgelegt.\nJetzt ist Feierabend.',
                style: style),
            const SizedBox(height: 12),
            const Spacer(),
            Text('Ansehen', style: style),
          ],
        ),
      ),
    );
  }
}
